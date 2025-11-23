From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitchrevived: init
Date: Sun, 23 Nov 2025 09:55:16 +0000
Message-ID: <463239.rc2553943179@nixpkgs.nixlore.dev>
In-Reply-To: <463239.patch.c2b83d456850@nixpkgs.nixlore.dev>
References: <463239@nixpkgs.nixlore.dev> <463239.patch.c2b83d456850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463239#discussion_r2553943179
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nitchrevived/package.nix b/pkgs/by-name/ni/nitchrevived/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  pname = "nitchrevived";
> +  version = "0.1.7.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "gnuvalerie";
> +    repo = "nitchrevived";
> +    tag = "${version}";
> +    sha256 = "sha256-R0grP4QcQeTvUAvSYCAxwD0Nw3fEXPWP3ImE60lK3QA=";

```suggestion
    hash = "sha256-R0grP4QcQeTvUAvSYCAxwD0Nw3fEXPWP3ImE60lK3QA=";
```
