From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add nora caching proxy
Date: Sun, 18 Oct 2026 17:25:34 +0000
Message-ID: <572563.rc4307966551@nixpkgs.nixlore.dev>
In-Reply-To: <572563.patch.9dd64d60bffd@nixpkgs.nixlore.dev>
References: <572563@nixpkgs.nixlore.dev> <572563.patch.9dd64d60bffd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572563#discussion_r4307966551
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nora/package.nix b/pkgs/by-name/no/nora/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  doCheck = true;
> +  doInstallCheck = true;
> +
> +  meta = {
> +    description = "NORA Artifact Registry";
> +    longDescription = "Lightweight multi-format artifact registry supporting Docker, Maven, npm, and more.";

This seems like it should be the normal description; the one you have currently doesn't really tell me anything about the package. (Long descriptions are typically multiple lines.)
