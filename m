From: "BerriJ" <BerriJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: beszel
Date: Fri, 13 Nov 2026 06:04:02 +0000
Message-ID: <583287.c6845548052@nixpkgs.nixlore.dev>
In-Reply-To: <583287@nixpkgs.nixlore.dev>
References: <583287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583287#issuecomment-6845548052
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

V0.21.2 got released: https://github.com/henrygd/beszel/releases/tag/v0.21.2
So updating this in nixpkgs will close this. However, we probably don't want to do a simple version bump because of: https://github.com/henrygd/beszel/issues/2724
Maybe we want to follow homebrew and set a [message](https://github.com/Homebrew/homebrew-core/pull/321633/changes#diff-010404bd8a19cd3c3728373072bd48f68c34474d459b043c29e62c515b7feef1R31)? Or just use this build tag?
