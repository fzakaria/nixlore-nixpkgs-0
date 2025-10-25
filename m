From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ducker: init at 0.5.4
Date: Sat, 25 Oct 2025 14:37:11 +0000
Message-ID: <455513.rc2462863001@nixpkgs.nixlore.dev>
In-Reply-To: <455513.patch.6101630b25a9@nixpkgs.nixlore.dev>
References: <455513@nixpkgs.nixlore.dev> <455513.patch.6101630b25a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455513#discussion_r2462863001
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/ducker/package.nix b/pkgs/by-name/du/ducker/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "ducker";
> +  version = "0.5.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "robertpsoane";
> +    repo = "ducker";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
