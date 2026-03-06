From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] altair: add darwin support
Date: Fri, 06 Mar 2026 01:51:52 +0000
Message-ID: <436155.rc2893341432@nixpkgs.nixlore.dev>
In-Reply-To: <436155.patch.2381bb7f8b79@nixpkgs.nixlore.dev>
References: <436155@nixpkgs.nixlore.dev> <436155.patch.2381bb7f8b79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436155#discussion_r2893341432
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/altair/package.nix b/pkgs/by-name/al/altair/package.nix
> @@ -1,42 +1,96 @@
> [...]
> +    inherit pname version;
> +    src = sources.x86_64-linux or throwSystem;
> +  };
> +
> +  linux = appimageTools.wrapType2 {
> +    inherit pname version;
> +
> +    src = sources.x86_64-linux;

```suggestion
    src = sources.x86_64-linux or throwSystem;
```
