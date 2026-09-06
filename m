From: "joe-saronic" <joe-saronic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pymap3d: init at 3.2.0
Date: Sun, 06 Sep 2026 20:21:04 +0000
Message-ID: <560335.c5561918494@nixpkgs.nixlore.dev>
In-Reply-To: <560335@nixpkgs.nixlore.dev>
References: <560335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560335#issuecomment-5561918494
X-GitHub-Login: joe-saronic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage I've made all the suggested changes. My original passthru definition was broken, which is fixed now, but I also found that `scikit-survival` had the same issue. Still working on this fix: https://github.com/NixOS/nixpkgs/pull/560673.
