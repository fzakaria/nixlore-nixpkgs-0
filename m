From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/incus/virtual-machine: drop old qemuImage builder
Date: Tue, 24 Nov 2026 17:05:38 +0000
Message-ID: <592593.rc4683649257@nixpkgs.nixlore.dev>
In-Reply-To: <592593.patch.deb8212f8458@nixpkgs.nixlore.dev>
References: <592593@nixpkgs.nixlore.dev> <592593.patch.deb8212f8458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592593#discussion_r4683649257
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/incus-virtual-machine.nix b/nixos/modules/virtualisation/incus-virtual-machine.nix
> @@ -23,14 +23,6 @@ in
>    ];
>  
>    config = {
> -    system.build.qemuImage = import ../../lib/make-disk-image.nix {

as discussed on matrix, let's make this a throw with a message pointing users to repartImage instead.
