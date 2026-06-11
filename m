From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/syncthing: fix defaults config and use PATCH for settings
Date: Thu, 11 Jun 2026 10:27:24 +0000
Message-ID: <529449.r4475789536@nixpkgs.nixlore.dev>
In-Reply-To: <529449@nixpkgs.nixlore.dev>
References: <529449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529449#pullrequestreview-4475789536
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

A general comment regarding the `PUT` v.s `PATCH` curl arguments:

The NixOS module's default behavior is designed such that Nix settings override settings one might set in the GUI imperatively. For folders & devices we have `services.syncthing.override{Folders,Devices}`, that allows to disable that, but I'm not sure I'd like to add a setting that will allow imperative general settings. That would miss the whole point of the NixOS module don't you think?
