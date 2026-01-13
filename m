From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zelbar: init at 1.2.0
Date: Tue, 13 Jan 2026 08:54:08 +0000
Message-ID: <472969.rc2685473662@nixpkgs.nixlore.dev>
In-Reply-To: <472969.patch.fb9716b40f3f@nixpkgs.nixlore.dev>
References: <472969@nixpkgs.nixlore.dev> <472969.patch.fb9716b40f3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472969#discussion_r2685473662
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zelbar/update.sh b/pkgs/by-name/ze/zelbar/update.sh

Can this be `bashNonInteractive` instead?

```suggestion
#!nix-shell -i bash -p bashNonInteractive common-updater-scripts nixfmt zon2nix
```
