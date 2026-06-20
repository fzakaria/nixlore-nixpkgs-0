From: "zhjie" <zhjie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ghostel: fix Darwin build
Date: Sat, 20 Jun 2026 11:21:13 +0000
Message-ID: <533581.c4757528402@nixpkgs.nixlore.dev>
In-Reply-To: <533581@nixpkgs.nixlore.dev>
References: <533581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533581#issuecomment-4757528402
X-GitHub-Login: zhjie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this for now: the initial fix was incomplete. It avoided the Ghostty benchmark DarwinSdkNotFound path, but a full system build exposed another Ghostel install issue where the Zig build tries to write ../ghostel-module.dylib under /nix/store. I will rework and reopen with a complete fix.
