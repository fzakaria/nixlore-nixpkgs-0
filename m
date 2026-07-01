From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seamonkey: init at 2.53.23
Date: Wed, 01 Jul 2026 22:12:41 +0000
Message-ID: <510712.rc3509327921@nixpkgs.nixlore.dev>
In-Reply-To: <510712.patch.a3ae4b6100ad@nixpkgs.nixlore.dev>
References: <510712@nixpkgs.nixlore.dev> <510712.patch.a3ae4b6100ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510712#discussion_r3509327921
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -23317,6 +22768,11 @@
>      githubId = 77415970;
>      name = "Redhawk";
>    };
> +  redhood = {
> +     name = "Alice Liddell";
> +     github = "petalmaya";
> +     githubId = "258934709";

```suggestion
    name = "Alice Liddell";
    github = "petalmaya";
    githubId = 258934709;
```
Seems there is one space too much identation
