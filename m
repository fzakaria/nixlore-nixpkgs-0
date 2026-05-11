From: "jelni" <jelni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ratty: init at 0.2.0
Date: Mon, 11 May 2026 19:00:26 +0000
Message-ID: <519090.rc3221420528@nixpkgs.nixlore.dev>
In-Reply-To: <519090.patch.31bb3428cd72@nixpkgs.nixlore.dev>
References: <519090@nixpkgs.nixlore.dev> <519090.patch.31bb3428cd72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519090#discussion_r3221420528
X-GitHub-Login: jelni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ratty/package.nix b/pkgs/by-name/ra/ratty/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +        ]
> +      }"
> +  '';
> +
> +  __structuredAttrs = true;
> +
> +  meta = {
> +    description = "A GPU-rendered terminal emulator with inline 3D graphics";

package descriptions should not start with “a” https://nixos.org/manual/nixpkgs/unstable/#var-meta-description 🐀
