From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openterface-qt: 0.3.18 -> 0.5.28
Date: Sun, 23 Aug 2026 18:09:43 +0000
Message-ID: <554774.rc3839218120@nixpkgs.nixlore.dev>
In-Reply-To: <554774.rc3824323950@nixpkgs.nixlore.dev>
References: <554774@nixpkgs.nixlore.dev> <554774.rc3824323950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554774#discussion_r3839218120
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openterface-qt/package.nix b/pkgs/by-name/op/openterface-qt/package.nix
> @@ -22,29 +28,39 @@ let
>  in

👍 There seem to be several "sources of truth" for the necessary rules in the upstream repo. I would probably pull in this file verbatim, and get rid of the existing `udevRules` binding.

https://github.com/TechxArtisanStudio/Openterface_QT/blob/4df2e5fe16de2fb7de03f10167bff6bb51b2ea9f/packaging/archlinux/openterfaceqt-udev.rules#L4

Or copy the `postInstall` from the [upstream Nix package](https://github.com/TechxArtisanStudio/Openterface_QT/blob/4df2e5fe16de2fb7de03f10167bff6bb51b2ea9f/flake.nix#L168-L176).
