From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-sitelen-pona: init at 1.1.0
Date: Sun, 26 Apr 2026 03:39:13 +0000
Message-ID: <513522.rc3142934841@nixpkgs.nixlore.dev>
In-Reply-To: <513522.patch.9a3fd1b09bf7@nixpkgs.nixlore.dev>
References: <513522@nixpkgs.nixlore.dev> <513522.patch.9a3fd1b09bf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513522#discussion_r3142934841
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -25927,6 +25927,12 @@
> [...]
>      name = "Severen Redwood";
>    };
> +  ssnoer = {
> +    email = "ssnoer@proton.me";
> +    github = "Seba244c";
> +    githubId = 23051740;
> +    name = "Sebastian August Snoer";
> +  };

Maintainer entry must be added in a separate commit (within this PR! don't open a new one) that _precedes_ newly added content
