From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlequalizer: 1.0.0 -> 1.1.0
Date: Sun, 14 Dec 2025 18:18:52 +0000
Message-ID: <461805.rc2617379040@nixpkgs.nixlore.dev>
In-Reply-To: <461805.rc2616555763@nixpkgs.nixlore.dev>
References: <461805@nixpkgs.nixlore.dev> <461805.rc2616555763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461805#discussion_r2617379040
X-GitHub-Login: magnetophon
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

OK, done:

https://github.com/user-attachments/assets/4fa5893e-77f0-4c79-9191-55dc5932c4ce
