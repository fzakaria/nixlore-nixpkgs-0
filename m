From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud-notify_push: automatically install notify_push nextcloud app
Date: Fri, 24 Oct 2025 12:49:01 +0000
Message-ID: <451501.c3442990184@nixpkgs.nixlore.dev>
In-Reply-To: <451501@nixpkgs.nixlore.dev>
References: <451501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451501#issuecomment-3442990184
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks the test for this:
```
       Definition values:
       - In `<unknown-file>': <derivation nextcloud-app-notify_push-1.2.0>
       - In `/home/ma27/Projects/nixpkgs/nixos/modules/services/web-apps/nextcloud-notify_push.nix': <derivation nextcloud-app-notify_push-1.2.0>
       Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
```
