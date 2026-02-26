From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 7.90.0 -> 8.0.0
Date: Thu, 26 Feb 2026 18:03:41 +0000
Message-ID: <494253.rc2860538556@nixpkgs.nixlore.dev>
In-Reply-To: <494253.patch.775bf22e7b59@nixpkgs.nixlore.dev>
References: <494253@nixpkgs.nixlore.dev> <494253.patch.775bf22e7b59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494253#discussion_r2860538556
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
> @@ -163,15 +163,15 @@ stdenv.mkDerivation (finalAttrs: {
>      fetcherVersion = 1;
>      hash =
>        if withAppleEmojis then
> -        "sha256-sXDAAbrRFgOT+wRZqHAjEudmcUdBEbpkPWJpiB+MqDw="
> +        "sha256-XNXUKAZPBFtqLe3rvS8KwzefkyDT2vBIkmzQSMPbPyY="
>        else
> -        "sha256-uEXm4lFTJ7U9I/I1UiETy1fIHzAPP7tr9SsPQ5lWsFw=";
> +        "sha256-vMdflxD6DTznu9NVDYMEBGCrSWa6hIxpY+OkQu6JKnE=";

I got a hash mismatch on darwin
```bash
signal-desktop-sticker-creator> patching script interpreter paths in /nix/store/8wj0ff0x7b8qfpqfm0fxrp86pfrpqgky-signal-desktop-sticker-creator-8.0.0
error: hash mismatch in fixed-output derivation '/nix/store/h30in8vqwir6xfsanarvkqijf10a6pry-signal-desktop-pnpm-deps.drv':
         specified: sha256-vMdflxD6DTznu9NVDYMEBGCrSWa6hIxpY+OkQu6JKnE=
            got:    sha256-TBKO0hlAxCoSmslFooaC3Vnx8AgjgNBdDLqElNMfqt8=
```
## `nixpkgs-review` result for [#494253](https://github.com/NixOS/nixpkgs/pull/494253)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 494253`
Commit: [`0d6f4165f53974be47413bbbefa1bf1e82b20206`](https://github.com/NixOS/nixpkgs/commit/0d6f4165f53974be47413bbbefa1bf1e82b20206) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0d6f4165f53974be47413bbbefa1bf1e82b20206..pull/494253/head))
Merge: [`67bd21882c28535b071b649d4f671797a871d4b2`](https://github.com/NixOS/nixpkgs/commit/67bd21882c28535b071b649d4f671797a871d4b2)

Logs: https://github.com/iamanaws/nixpkgs-review-gha/actions/runs/22453555503

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- signal-desktop
