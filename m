From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] werf-bin: init at 3.11.0
Date: Mon, 26 Oct 2026 14:52:08 +0000
Message-ID: <573842.rc4378687897@nixpkgs.nixlore.dev>
In-Reply-To: <573842.rc4377952578@nixpkgs.nixlore.dev>
References: <573842@nixpkgs.nixlore.dev> <573842.rc4377952578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573842#discussion_r4378687897
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/werf-bin/package.nix b/pkgs/by-name/we/werf-bin/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    longDescription = ''
> +      werf is a CNCF Sandbox CLI tool to implement full-cycle CI/CD to
> +      Kubernetes easily. werf integrates into your CI system and leverages
> +      familiar and reliable technologies, such as Git, Dockerfile, Helm, and
> +      Buildah.
> +    '';
> +    homepage = "https://werf.io";
> +    changelog = "https://github.com/werf/werf/releases/tag/v${finalAttrs.version}";

Yeah, but then you hit #367739.
