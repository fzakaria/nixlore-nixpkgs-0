From: "twoneis" <twoneis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iceshrimp: init at 2025.1-beta5.patch3.security2
Date: Wed, 25 Nov 2026 10:32:54 +0000
Message-ID: <434764.c7159846694@nixpkgs.nixlore.dev>
In-Reply-To: <434764@nixpkgs.nixlore.dev>
References: <434764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434764#issuecomment-7159846694
X-GitHub-Login: twoneis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hesiod are you still interested in this? I currently have a [working instance](https://git.mira.quest/mira/nixcfg/src/commit/96c7515bf49bccdbf879659a13116478b2c59892/overlays/iceshrimp/package.nix) (with some issues but I believe non of them are related to the package itself) based largely on this. The main issue with this one seems to be that you just did not set dotnet-runtime; Besides that I bumped to the latest version, add support for using libVips for image processing and I tried to get nativeAOT working but have not managed that last part yet.
