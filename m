From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic-session fixes
Date: Mon, 19 Jan 2026 13:04:59 +0000
Message-ID: <481624.c3768246777@nixpkgs.nixlore.dev>
In-Reply-To: <481624@nixpkgs.nixlore.dev>
References: <481624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481624#issuecomment-3768246777
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't this vendor the patch? #476406

~~We can fetch the patch due to it already being merged upstream, though we should be using `fetchpatch2` per https://github.com/NixOS/nixpkgs/blob/ace24a96b5c7932a4955b151aa8b37e4cb154496/pkgs/README.md#fetching-patches~~

Despite the patch URL being upstream, it isn't actually merged so should be vendored until https://github.com/pop-os/cosmic-session/pull/180 is merged
