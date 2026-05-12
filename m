From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] various: add iOS and iOS simulator cross-compilation
Date: Tue, 12 May 2026 02:38:15 +0000
Message-ID: <512100.c4426886982@nixpkgs.nixlore.dev>
In-Reply-To: <512100@nixpkgs.nixlore.dev>
References: <512100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512100#issuecomment-4426886982
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i would think there's still somestuff in the stack that would result in 'exec error' from the mismatched platform

Another thing that might trip you too is getting Xcode in the Nix store as Apple only ships it in a xip file. You can use https://github.com/saagarjha/unxip on Linux to extract it (I'm packaging it in #509238).
