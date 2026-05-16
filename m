From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Sat, 16 May 2026 11:26:23 +0000
Message-ID: <487711.rc3252730884@nixpkgs.nixlore.dev>
In-Reply-To: <487711.patch.a84cf49a7a27@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.patch.a84cf49a7a27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r3252730884
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/binary/generic.nix b/pkgs/development/tools/electron/binary/generic.nix

Shouldn't we be passing `electron = finalAttrs.finalPackage` here?

I'd suggest adding an extra arg to the `common` function called `finalAttrs:` and then passing `finalAttrs` to it when calling `common` inside `mkDerivation`
