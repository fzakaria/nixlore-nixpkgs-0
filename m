From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eb-garamond: switch to installFonts
Date: Tue, 03 Mar 2026 16:43:01 +0000
Message-ID: <496174.c3992256882@nixpkgs.nixlore.dev>
In-Reply-To: <496174@nixpkgs.nixlore.dev>
References: <496174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496174#issuecomment-3992256882
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @drupol its there so nix doesn't run `make install` by default. Is there a way to turn that part off? Didn't find anything in the docs for stdenv

Perhaps `dontInstall = true;` ?
