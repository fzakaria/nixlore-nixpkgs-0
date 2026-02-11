From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] generate-answer-file: init at 2.2
Date: Wed, 11 Feb 2026 14:41:11 +0000
Message-ID: <489390.rc2793674158@nixpkgs.nixlore.dev>
In-Reply-To: <489390.patch.751b46f7513c@nixpkgs.nixlore.dev>
References: <489390@nixpkgs.nixlore.dev> <489390.patch.751b46f7513c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489390#discussion_r2793674158
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/generate-answer-file/package.nix b/pkgs/by-name/ge/generate-answer-file/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    license = licenses.mit; # or whatever applies
> +    maintainers = with maintainers; [ Cairnstew ];
> +    platforms = platforms.all;
> +  };
> +
> +  # Path to your source directory
> +  src = fetchFromGitHub {
> +    owner = "Carinstew";

```suggestion
    owner = "SvenGroot";
```
`fetchFromGithub` fetch releases, your fork doesn't have the releases
Also, you've not made significant new commits to the repo that would justify putting your fork instead of the original repo.
