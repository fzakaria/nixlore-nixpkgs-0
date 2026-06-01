From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Mon, 01 Jun 2026 02:06:08 +0000
Message-ID: <487711.c4589023948@nixpkgs.nixlore.dev>
In-Reply-To: <487711@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#issuecomment-4589023948
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This currently used wrapper sets ELECTRON_IS_DEV=0, but not ELECTRON_FORCE_IS_PACKAGED=1 so it correctly drops two args, because it doesn't think it's packaged.

The flags are equivalent, which is why I only set the one.
https://github.com/sindresorhus/electron-is-dev/blob/2ec87437a55faab1c22e74a9509839b60b809989/index.js#L11
