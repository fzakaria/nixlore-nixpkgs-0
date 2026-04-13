From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/picom: refactor
Date: Mon, 13 Apr 2026 13:31:35 +0000
Message-ID: <473601.rc3073316146@nixpkgs.nixlore.dev>
In-Reply-To: <473601.patch.abfc08fd50e8@nixpkgs.nixlore.dev>
References: <473601@nixpkgs.nixlore.dev> <473601.patch.abfc08fd50e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473601#discussion_r3073316146
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/picom.nix b/nixos/modules/services/x11/picom.nix
> @@ -1,68 +1,23 @@
> [...]
>  
>  in
>  {
> -
>    imports = [
>      (mkAliasOptionModule [ "services" "compton" ] [ "services" "picom" ])
> +
> +    # Removed options

```suggestion
```
