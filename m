From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpgframework: init at 5.6.1; commlink6: init at 1.14.0
Date: Fri, 27 Nov 2026 14:56:02 +0000
Message-ID: <589177.rc4720847411@nixpkgs.nixlore.dev>
In-Reply-To: <589177.patch.6aa1dd9fc31e@nixpkgs.nixlore.dev>
References: <589177@nixpkgs.nixlore.dev> <589177.patch.6aa1dd9fc31e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589177#discussion_r4720847411
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpgframework/package.nix b/pkgs/by-name/rp/rpgframework/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  version = "5.6.1";
> +
> +  __structuredAttrs = true;
> +
> +  strictDeps = true;
> +
> +  checkMeta = true;

The whitespace here is unusual and I think distracting as a result.
```suggestion
  pname = "rpgframework";
  version = "5.6.1";

  __structuredAttrs = true;
  strictDeps = true;

  checkMeta = true;
```
