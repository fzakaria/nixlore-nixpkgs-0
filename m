From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Sat, 18 Apr 2026 22:07:55 +0000
Message-ID: <487711.rc3105912637@nixpkgs.nixlore.dev>
In-Reply-To: <487711.rc2790523578@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.rc2790523578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r3105912637
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix

Or you (as an end-user, not talking about this PR) can just append to `electronWrapperArgs` in `preInstall` and then this PR doesn't need to make any changes here.
