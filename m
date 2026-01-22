From: "rumlenordstroem" <rumlenordstroem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] memos: fixed broken module
Date: Thu, 22 Jan 2026 23:14:16 +0000
Message-ID: <482762.rc2718984745@nixpkgs.nixlore.dev>
In-Reply-To: <482762.rc2718378548@nixpkgs.nixlore.dev>
References: <482762@nixpkgs.nixlore.dev> <482762.rc2718378548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482762#discussion_r2718984745
X-GitHub-Login: rumlenordstroem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/memos.nix b/nixos/modules/services/misc/memos.nix
> @@ -1,198 +1,136 @@
> [...]
> -          "~@clock"
> -          "~@raw-io"
> -          "~@privileged"
> -          "~@resources"
> -        ];
> -        CapabilityBoundingSet = [
> -          " " # Reset all capabilities to an empty set
> -        ];

Mainly to run Memos as a systemd service as the show in their [documentation](https://usememos.com/docs/installation/binary#as-a-service-systemd) and prevent breakage. But I will added them back now. I guess it makes sense to have this application sandboxed.
