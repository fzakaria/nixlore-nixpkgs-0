From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qalculate-gtk: fixing mac integration
Date: Thu, 23 Apr 2026 16:28:48 +0000
Message-ID: <512556.rc3132270915@nixpkgs.nixlore.dev>
In-Reply-To: <512556.patch.efcf03df083f@nixpkgs.nixlore.dev>
References: <512556@nixpkgs.nixlore.dev> <512556.patch.efcf03df083f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512556#discussion_r3132270915
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qa/qalculate-gtk/package.nix b/pkgs/by-name/qa/qalculate-gtk/package.nix

I'm surprised these are not picked up by `wrapHAppsHook3`. Have you tried avoiding this?
