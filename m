From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noctalia-shell: init at 3.7.5
Date: Fri, 12 Dec 2025 19:52:38 +0000
Message-ID: <470084.rc2615401241@nixpkgs.nixlore.dev>
In-Reply-To: <470084.patch.91aa5543661e@nixpkgs.nixlore.dev>
References: <470084@nixpkgs.nixlore.dev> <470084.patch.91aa5543661e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470084#discussion_r2615401241
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noctalia-shell/package.nix b/pkgs/by-name/no/noctalia-shell/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    qtWrapperArgs+=(
> +      --prefix PATH : ${lib.makeBinPath runtimeDeps}
> +      --add-flags "-p $out/share/noctalia-shell"
> +    )
> +  '';
> +
> +  meta = {
> +    description = "A sleek and minimal desktop shell thoughtfully crafted for Wayland, built with Quickshell.";

```suggestion
    description = "Sleek and minimal desktop shell thoughtfully crafted for Wayland, built with Quickshell";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
