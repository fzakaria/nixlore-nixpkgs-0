From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] objection: init at 1.12.3
Date: Mon, 25 Aug 2025 03:17:15 +0000
Message-ID: <436279.rc2297006821@nixpkgs.nixlore.dev>
In-Reply-To: <436279.patch.7f56fa95fc56@nixpkgs.nixlore.dev>
References: <436279@nixpkgs.nixlore.dev> <436279.patch.7f56fa95fc56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436279#discussion_r2297006821
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -18673,6 +18673,12 @@
> [...]
>      githubId = 99221043;
>    };
> +  nullstring1 = {
> +    email = "nullstring1+nixpkgs@nullstring.one";
> +    name = "nullstring1";
> +    github = "nullstring1";
> +    githubId = 53035336;
> +  };

please do a rebase, the `add <maintainer>` commit should precede the package commit
