From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.anki-mac-helper: fix build and add update script
Date: Sat, 07 Nov 2026 02:15:09 +0000
Message-ID: <584031.c6700875013@nixpkgs.nixlore.dev>
In-Reply-To: <584031@nixpkgs.nixlore.dev>
References: <584031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584031#issuecomment-6700875013
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't own any hardware that can legally run macOS, so I can't really dig into the details of this well myself, but from my perspective the 0.1.1 version seems right.

Like, yes this is built from the anki source code, but it's built from this part, which does specify the 0.1.1 version: https://github.com/ankitects/anki/blob/63b419ef63c7910b8d8f5b6aad57ef26ae506771/qt/mac/pyproject.toml#L7

And similarly, anki's uv.lock specifies `0.1.1` for the package. Can you explain a little more why those versions have to match in nixpkgs even though they don't match for upstream anki as best I can tell?
