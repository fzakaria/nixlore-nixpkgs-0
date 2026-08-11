From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pgactive: init at 2.1.8
Date: Tue, 11 Aug 2026 07:15:11 +0000
Message-ID: <551368.rc3755950893@nixpkgs.nixlore.dev>
In-Reply-To: <551368.patch.3296d4339a23@nixpkgs.nixlore.dev>
References: <551368@nixpkgs.nixlore.dev> <551368.patch.3296d4339a23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551368#discussion_r3755950893
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -26521,6 +26521,12 @@
> [...]
>      name = "Stephan Jau";
>    };
> +  sjcobb = {
> +    email = "sjcobb2003@gmail.com";
> +    github = "sjcobb2022";
> +    githubId = 68509699;
> +    name = "sjcobb";
> +  };

Please swap the order of the two commits - you need to add yourself as maintainer first, before referencing the entry in the extension. Otherwise there will be an intermediate broken state after your first commit.
