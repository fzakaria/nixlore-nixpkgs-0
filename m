From: "SeTSeR" <SeTSeR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] far2l: Enable plugins
Date: Tue, 30 Jun 2026 00:06:04 +0000
Message-ID: <536419.rc3495384299@nixpkgs.nixlore.dev>
In-Reply-To: <536419.rc3488676191@nixpkgs.nixlore.dev>
References: <536419@nixpkgs.nixlore.dev> <536419.rc3488676191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536419#discussion_r3495384299
X-GitHub-Login: SeTSeR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/far2l/package.nix b/pkgs/by-name/fa/far2l/package.nix

If there are no any serious problems in released version, I'd prefer not to include some trunk commit in nixpkgs. At least because we have a bot for automatic version bumps, and it may fail to recognize if new version was actually released. Though I may be wrong about practices here, maybe someone more competent will correct me.
