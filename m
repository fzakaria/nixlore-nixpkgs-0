From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyphanet: rename from freenet
Date: Thu, 27 Aug 2026 13:18:46 +0000
Message-ID: <554495.rc3872068244@nixpkgs.nixlore.dev>
In-Reply-To: <554495.patch.ed67a1e3aaaa@nixpkgs.nixlore.dev>
References: <554495@nixpkgs.nixlore.dev> <554495.patch.ed67a1e3aaaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554495#discussion_r3872068244
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hyphanet.nix b/nixos/modules/services/networking/hyphanet.nix
> @@ -0,0 +1,57 @@
> [...]
> +      group = userName;
> +      description = "Hyphanet daemon user";
> +      home = varDir;
> +      createHome = true;
> +      uid = config.ids.uids.hyphanet;
> +    };
> +
> +    users.groups.${userName}.gid = config.ids.gids.hyphanet;

```suggestion
    users.groups.${userName} = { };
```
