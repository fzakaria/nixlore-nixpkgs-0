From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geode-cli: init at 3.9.0
Date: Mon, 08 Dec 2025 18:38:05 +0000
Message-ID: <467688.rc2599726323@nixpkgs.nixlore.dev>
In-Reply-To: <467688.patch.25a039e154e8@nixpkgs.nixlore.dev>
References: <467688@nixpkgs.nixlore.dev> <467688.patch.25a039e154e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467688#discussion_r2599726323
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -18987,6 +18924,12 @@
>      github = "nosewings";
>      githubId = 24929858;
>    };
> +  not-a-cow = {

```suggestion
  not-a-cowfr = {
```
One last thing:
https://github.com/NixOS/nixpkgs/blob/051fba1b1e1e726c8ca5abd175e7ab7372af0ce5/maintainers/maintainer-list.nix#L34
If you really want you can keep it as `not-a-cow`, but making it the same as the github handle makes things like pinging based on `meta.maintainers` a lot easier.
