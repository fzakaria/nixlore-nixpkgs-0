From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] COSMIC stable 1.7.0
Date: Sun, 30 Aug 2026 13:52:07 +0000
Message-ID: <556651.c5469084332@nixpkgs.nixlore.dev>
In-Reply-To: <556651@nixpkgs.nixlore.dev>
References: <556651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556651#issuecomment-5469084332
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested the build and the derivations on x86. That part LGTM.


> Higher scrutnity on the workarounds (in cosmic-app-library and cosmic-launcher) would be nice.

I think because `xdgen-generate` derivation is not `callPackaged` this is a potential regression for cross-compilation?
