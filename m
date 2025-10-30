From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadlock-mod-manager: init at 0.10.1
Date: Thu, 30 Oct 2025 00:56:49 +0000
Message-ID: <456702.rc2476114268@nixpkgs.nixlore.dev>
In-Reply-To: <456702.patch.63b308f98b46@nixpkgs.nixlore.dev>
References: <456702@nixpkgs.nixlore.dev> <456702.patch.63b308f98b46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456702#discussion_r2476114268
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -23241,6 +23219,12 @@
> [...]
>      matrix = "@schrobingus:matrix.org";
>    };
> +  schromp = {
> +    email = "schromp@echsen.club";
> +    github = "schromp";
> +    githubId = 103186360;
> +    matrix = "@schromp:echsen.club";
> +  }

```suggestion
  };
```

Also this should be a separate commit
