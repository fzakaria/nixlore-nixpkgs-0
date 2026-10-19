From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grimoire-deadlock: init at 1.35.1
Date: Mon, 19 Oct 2026 21:07:07 +0000
Message-ID: <519608.rc4318876586@nixpkgs.nixlore.dev>
In-Reply-To: <519608.patch.f3b0b1dde682@nixpkgs.nixlore.dev>
References: <519608@nixpkgs.nixlore.dev> <519608.patch.f3b0b1dde682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519608#discussion_r4318876586
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vp/vpkmerge-cli/package.nix b/pkgs/by-name/vp/vpkmerge-cli/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    tag = "v0.23.1";
> +    hash = "sha256-U+5RwdWv7CkmMHb5/kLbLfbqljFHFMQqJTsd4M3SJBI=";
> +  };
> +
> +  cargoHash = "sha256-6B7B4Q8ae1csttZPEspuQL25g4viVYc27f2vR4zLWNg=";
> +
> +  buildAndTestSubdir = "vpkmerge-cli";
> +

```suggestion

  __structuredAttrs = true;

```
