From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Sat, 18 Apr 2026 22:13:40 +0000
Message-ID: <487711.rc3105919005@nixpkgs.nixlore.dev>
In-Reply-To: <487711.rc2790523578@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.rc2790523578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r3105919005
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix

That's fine, but in that case it needs to issue a warning that `commandLineArgs` will be (or has been) replaced with `electronWrapperArgs`, and tell the user how to update. In any case the current deprecation notice should be reverted for now and this PR can take care of properly deprecating `commandLineArgs`.
