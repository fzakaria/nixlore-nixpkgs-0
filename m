From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-today: init at 0.1.7
Date: Tue, 16 Jun 2026 18:22:17 +0000
Message-ID: <532229.rc3423054190@nixpkgs.nixlore.dev>
In-Reply-To: <532229.patch.14bec770ed3c@nixpkgs.nixlore.dev>
References: <532229@nixpkgs.nixlore.dev> <532229.patch.14bec770ed3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532229#discussion_r3423054190
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-today/package.nix b/pkgs/by-name/gi/git-today/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  version = "0.1.7";
> +
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "bitSheriff";
> +    repo = "git-today";
> +    rev = "v${version}";

finalAttrs
```suggestion
    rev = "v${finalAttrs.version}";
```
