From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisp: init at 1.6.1
Date: Thu, 08 Oct 2026 20:18:41 +0000
Message-ID: <542081.rc4223716969@nixpkgs.nixlore.dev>
In-Reply-To: <542081.patch.72e309d088b4@nixpkgs.nixlore.dev>
References: <542081@nixpkgs.nixlore.dev> <542081.patch.72e309d088b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542081#discussion_r4223716969
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whisp/package.nix b/pkgs/by-name/wh/whisp/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  __structuredAttrs = true;
> +
> +  meta = {
> +    description = "The Anti-Note for GNOME";

`description` could probably be a bit more informative. Also note the guidelines for this attribute: https://nixos.org/manual/nixpkgs/unstable/#var-meta-description

A suggestion (feel free to come up with something else):

```suggestion
    description = "Note-taking application for the GNOME desktop environment inspired by the 'anti-note' philosophy";
```
