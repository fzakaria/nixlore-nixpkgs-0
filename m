From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protopedal: init at 2.5
Date: Sun, 10 Aug 2025 16:25:21 +0000
Message-ID: <432559.rc2265351438@nixpkgs.nixlore.dev>
In-Reply-To: <432559.patch.c70771cc5fa6@nixpkgs.nixlore.dev>
References: <432559@nixpkgs.nixlore.dev> <432559.patch.c70771cc5fa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432559#discussion_r2265351438
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protopedal/package.nix b/pkgs/by-name/pr/protopedal/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  pname = "protopedal";
> +  version = "2.5";
> +
> +  src = fetchFromGitLab {
> +    owner = "openirseny";
> +    repo = "protopedal";
> +    rev = "release-${version}";
> +    sha256 = "0l9y7b2rawnpyp10h7rji7x7g8hpjch4g9a2b8fa44w4zakfv3nw";

```suggestion
    hash = "";
```
if you don't know how to generate hash:
1. (from Nixpkgs clone) `nix-build -A protopedal.src`
2. you'll see the hash mismatch error
3. copy the second hash and insert it here
