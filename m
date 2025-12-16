From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite: init at 0-unstable-2025-01-06
Date: Tue, 16 Dec 2025 15:36:18 +0000
Message-ID: <428206.rc2623789207@nixpkgs.nixlore.dev>
In-Reply-To: <428206.patch.c12bf40a8cd8@nixpkgs.nixlore.dev>
References: <428206@nixpkgs.nixlore.dev> <428206.patch.c12bf40a8cd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428206#discussion_r2623789207
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphite/package.nix b/pkgs/by-name/gr/graphite/package.nix
> @@ -0,0 +1,243 @@
> [...]
> +      {
> +        fullName = "Graphite Branding License";
> +        shortName = "graphite-branding";
> +        url = "https://graphite.art/license/#branding";
> +        spdxId = "unknown";
> +        free = false;
> +        redistributable = true;
> +        deprecated = false;

```suggestion
        free = false;
        redistributable = true;
```
