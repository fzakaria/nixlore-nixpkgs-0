From: "bittner" <bittner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluetooth: add "auto" option to powerOnBoot for persisting power state
Date: Sun, 26 Apr 2026 15:44:24 +0000
Message-ID: <506168.rc3143729484@nixpkgs.nixlore.dev>
In-Reply-To: <506168.rc3143303060@nixpkgs.nixlore.dev>
References: <506168@nixpkgs.nixlore.dev> <506168.rc3143303060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506168#discussion_r3143729484
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/bluetooth.nix b/nixos/tests/bluetooth.nix
> @@ -0,0 +1,57 @@
> +{ lib, ... }:
> +{
> +  name = "bluetooth";
> +  meta.maintainers = with lib.maintainers; [ peterhoeg ];

I'm not really proficient with bluetooth, it's more that I'm fixing a one-time issue for myself. Also, I'm not yet in `lib.maintainers`.

But yeah, I can add myself to it. Maybe there's some improvement to do as a follow-up and I'll step in again. As you're apparently interested in the solution I'll add you too, if you don't mind.
