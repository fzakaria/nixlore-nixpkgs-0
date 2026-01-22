From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] memos: fixed broken module
Date: Thu, 22 Jan 2026 19:48:47 +0000
Message-ID: <482762.rc2718378548@nixpkgs.nixlore.dev>
In-Reply-To: <482762.patch.bcd237624f42@nixpkgs.nixlore.dev>
References: <482762@nixpkgs.nixlore.dev> <482762.patch.bcd237624f42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482762#discussion_r2718378548
X-GitHub-Login: kuflierl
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

Why did you remove the systemd settings responsible for sandboxing the process? Please add new sandboxing settings
