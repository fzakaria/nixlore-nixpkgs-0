From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Tue, 10 Feb 2026 22:07:26 +0000
Message-ID: <487711.rc2790523578@nixpkgs.nixlore.dev>
In-Reply-To: <487711.patch.e32b73dec8b6@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.patch.e32b73dec8b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r2790523578
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix

TBH, I would rather drop the `commandLineArgs` instead of further complicating its handling.
