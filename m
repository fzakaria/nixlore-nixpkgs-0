From: "bandithedoge" <bandithedoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlequalizer: 1.0.0 -> 1.1.0
Date: Sun, 14 Dec 2025 00:19:52 +0000
Message-ID: <461805.rc2616611434@nixpkgs.nixlore.dev>
In-Reply-To: <461805.rc2616555763@nixpkgs.nixlore.dev>
References: <461805@nixpkgs.nixlore.dev> <461805.rc2616555763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461805#discussion_r2616611434
X-GitHub-Login: bandithedoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zl/zlequalizer/package.nix b/pkgs/by-name/zl/zlequalizer/package.nix
> @@ -29,14 +30,16 @@
> [...]
>      owner = "ZL-Audio";
>      repo = "ZLEqualizer";
>      tag = "${finalAttrs.version}";
> -    hash = "sha256-9TmvjBXTrvR0+qnGDFhCczanxiry3d43QVn/pJLUREY=";
> +    hash = "sha256-c5Xg1rfe3Sgul+6dlg+G8QDAFk5t/Wq8tq7uweGsXEk=";
>      fetchSubmodules = true;
> +    # We need the .git to get the commit hash in the settings screen
> +    leaveDotGit = true;

Well, we already have the version in the Nix expression. As for the commit hash, I'm guessing it can be an arbitrary string, so it's probably alright to set it to something obvious like "nixpkgs".
