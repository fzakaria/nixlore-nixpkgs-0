From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cs2-chat-translator: init at 0.1.0
Date: Sun, 12 Jul 2026 12:39:36 +0000
Message-ID: <499663.rc3566311172@nixpkgs.nixlore.dev>
In-Reply-To: <499663.patch.73f99763c9e7@nixpkgs.nixlore.dev>
References: <499663@nixpkgs.nixlore.dev> <499663.patch.73f99763c9e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499663#discussion_r3566311172
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cs/cs2-chat-translator/package.nix b/pkgs/by-name/cs/cs2-chat-translator/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +buildNpmPackage {
> +  pname = "cs2-chat-translator";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "MeckeDev";
> +    repo = "cs2-chat-translator";
> +    rev = "main";

```suggestion
    tag = "${finalAttrs.version}";
```
`main` is not suitable for reproducibility
