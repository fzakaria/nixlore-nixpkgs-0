From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixie: init at 05.03.26
Date: Fri, 27 Mar 2026 00:44:55 +0000
Message-ID: <498042.rc2998420039@nixpkgs.nixlore.dev>
In-Reply-To: <498042.patch.9046279558b0@nixpkgs.nixlore.dev>
References: <498042@nixpkgs.nixlore.dev> <498042.patch.9046279558b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498042#discussion_r2998420039
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixie/package.nix b/pkgs/by-name/ni/nixie/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  pname = "nixie";
> +  version = "05.03.26";
> +
> +  src = fetchFromForgejo {
> +    domain = "forge.starlightnet.work";
> +    owner = "Team";
> +    repo = "nixie";
> +    rev = version;

```suggestion
    tag = version;
```
