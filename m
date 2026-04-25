From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.runtype: init at 0.5.3
Date: Sat, 25 Apr 2026 16:54:30 +0000
Message-ID: <513379.rc3142272322@nixpkgs.nixlore.dev>
In-Reply-To: <513379.patch.a2a9084d4497@nixpkgs.nixlore.dev>
References: <513379@nixpkgs.nixlore.dev> <513379.patch.a2a9084d4497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513379#discussion_r3142272322
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4027,6 +4027,12 @@
> [...]
>      githubId = 4730485;
>    };
> +  BrockoliniMorgan = {
> +    name = "Brock Morgan";
> +    email = "brockjamesmorgan@gmail.com";
> +    github = "BrockoliniMorgan";
> +    githubId = 166275321;
> +  };

Maintainer entry must _precede_ newly added content. Your first commit fails to evaluate
