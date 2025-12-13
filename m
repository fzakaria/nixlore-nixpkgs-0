From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noctalia-shell: init at 3.7.5
Date: Sat, 13 Dec 2025 16:44:08 +0000
Message-ID: <470084.rc2616406006@nixpkgs.nixlore.dev>
In-Reply-To: <470084.patch.91aa5543661e@nixpkgs.nixlore.dev>
References: <470084@nixpkgs.nixlore.dev> <470084.patch.91aa5543661e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470084#discussion_r2616406006
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noctalia-shell/package.nix b/pkgs/by-name/no/noctalia-shell/package.nix
> @@ -83,10 +74,11 @@ stdenvNoCC.mkDerivation rec {
>    '';
>  
>    meta = {
> -    description = "A sleek and minimal desktop shell thoughtfully crafted for Wayland, built with Quickshell.";
> +    description = "Sleek and minimal desktop shell thoughtfully crafted for Wayland, built with Quickshell.";

```suggestion
    description = "Sleek and minimal desktop shell thoughtfully crafted for Wayland, built with Quickshell";
```
One last thing, otherwise that should be everything from me. Both commits should also be squashed into the `init at ...` one, no need to have the second one separate.
