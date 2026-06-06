From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.prometheus-client: 0.24.1 -> 0.25.0; add nix-update-script, modernize
Date: Sat, 06 Jun 2026 19:04:02 +0000
Message-ID: <525109.c4640051367@nixpkgs.nixlore.dev>
In-Reply-To: <525109@nixpkgs.nixlore.dev>
References: <525109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525109#issuecomment-4640051367
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that's not going to work. All I got out of the build was:

1. wolfram-engine fails to build because it's proprietary (expected).
2. R takes a really long time to build.

So... I'm not going to try that again.
