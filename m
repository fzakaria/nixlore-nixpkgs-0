From: "claymorwan" <claymorwan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sm64coopdx: desktop entry
Date: Sat, 20 Dec 2025 18:48:59 +0000
Message-ID: <472708.c3678030473@nixpkgs.nixlore.dev>
In-Reply-To: <472708@nixpkgs.nixlore.dev>
References: <472708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472708#issuecomment-3678030473
X-GitHub-Login: claymorwan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this is a case where we should use `makeDesktopItem`/`copyDesktopItems` https://nixos.org/manual/nixpkgs/stable/#trivial-builder-makeDesktopItem

yea i wanted to do that but i don't know what im supposed to put for `$out`, like for example in `$out/bin/${finalAttrs.pname}`
