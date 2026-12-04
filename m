From: "maxskokov" <maxskokov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cilium-cni: init at 1.20.4
Date: Fri, 04 Dec 2026 16:07:59 +0000
Message-ID: <589134.rc4802344774@nixpkgs.nixlore.dev>
In-Reply-To: <589134.rc4801926988@nixpkgs.nixlore.dev>
References: <589134@nixpkgs.nixlore.dev> <589134.rc4801926988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589134#discussion_r4802344774
X-GitHub-Login: maxskokov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/cilium-cni/package.nix b/pkgs/by-name/ci/cilium-cni/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    "-s"
> +    "-w"
> +    "-X github.com/cilium/cilium/pkg/version.ciliumVersion=${finalAttrs.version}"
> +  ];
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";

Applied, thanks
