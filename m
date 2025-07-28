From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rv8: init at 0-unstable-2018-09-22
Date: Mon, 28 Jul 2025 19:46:44 +0000
Message-ID: <429161.rc2237711448@nixpkgs.nixlore.dev>
In-Reply-To: <429161.patch.a71a84c019a9@nixpkgs.nixlore.dev>
References: <429161@nixpkgs.nixlore.dev> <429161.patch.a71a84c019a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429161#discussion_r2237711448
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -199,6 +199,13 @@
> [...]
>    };
> +  _3442 = {
> +    name = "Alejandro Soto";
> +    email = "alejandro@34project.org";
> +    github = "3442";
> +    githubId = 31359863;
> +    keys = [ { fingerprint = "E142 1858 9D0D 90B5 2B1A  5368 F264 360B 2C09 05A6"; } ];
> +  };

Maintainer entry should be added in a separate commit (within this PR! don't open a new one) that precedes the new content
