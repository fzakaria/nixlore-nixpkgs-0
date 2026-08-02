From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cliproxyapi: init at 7.2.146
Date: Sun, 02 Aug 2026 10:16:07 +0000
Message-ID: <532540.rc3698671206@nixpkgs.nixlore.dev>
In-Reply-To: <532540.patch.764b86297198@nixpkgs.nixlore.dev>
References: <532540@nixpkgs.nixlore.dev> <532540.patch.764b86297198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532540#discussion_r3698671206
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cliproxyapi/package.nix b/pkgs/by-name/cl/cliproxyapi/package.nix

I have one huge problem with this. To authenticate, I need to `cd /var/lib/cliproxyapi` and then manually run `/nix/store/...-cliproxyapi/bin/cliproxyapi`. Is there a better way to authenticate?
