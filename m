From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Fri, 06 Feb 2026 23:21:50 +0000
Message-ID: <487711.c3863003766@nixpkgs.nixlore.dev>
In-Reply-To: <487711@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#issuecomment-3863003766
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related PRs, which tried to deal with the NIXOS_OZONE_WL stuff:
- (reverted) https://github.com/NixOS/nixpkgs/pull/388063 
- https://github.com/NixOS/nixpkgs/pull/389943

Important conclusion is that having `--enable-features` set to something automatically will not allow us to specify anything else in another `--enable-features`, because chromium doesn't accept duplicate arguments.
