From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] timr-tui: 1.6.1 -> 1.8.0
Date: Wed, 15 Apr 2026 18:50:33 +0000
Message-ID: <508611.rc3088688537@nixpkgs.nixlore.dev>
In-Reply-To: <508611.patch.df175d75df30@nixpkgs.nixlore.dev>
References: <508611@nixpkgs.nixlore.dev> <508611.patch.df175d75df30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508611#discussion_r3088688537
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/timr-tui/package.nix b/pkgs/by-name/ti/timr-tui/package.nix
> @@ -55,12 +55,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    passthru.updateScript = nix-update-script { };
>  
>    meta = {
> -    description = "TUI to organize your time: Pomodoro, Countdown, Timer";
> +    description = "TUI to organize your time: Pomodoro, Countdown, Timer, Event.";

```suggestion
    description = "TUI to organize your time: Pomodoro, Countdown, Timer, Event";
```
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
