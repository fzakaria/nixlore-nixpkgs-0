From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tf: init at 2.11.1
Date: Sat, 13 Sep 2025 09:19:16 +0000
Message-ID: <442480.rc2346193069@nixpkgs.nixlore.dev>
In-Reply-To: <442480.patch.7f1c48cc9c28@nixpkgs.nixlore.dev>
References: <442480@nixpkgs.nixlore.dev> <442480.patch.7f1c48cc9c28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442480#discussion_r2346193069
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tf/tf/package.nix b/pkgs/by-name/tf/tf/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pname = "tf";
> +  version = "2.11.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "dex4er";
> +    repo = "tf";
> +    rev = "v${version}";
> +    sha256 = "sha256-EWD6BfOAZR/PucDhJmLStjBNVgXCLW45g8stVhoMyO8=";

```suggestion
    hash = "sha256-EWD6BfOAZR/PucDhJmLStjBNVgXCLW45g8stVhoMyO8=";
```
