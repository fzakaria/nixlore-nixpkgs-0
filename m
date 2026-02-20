From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.argostranslate: modernize, update, and enable tests
Date: Fri, 20 Feb 2026 20:32:41 +0000
Message-ID: <491472.c3937027161@nixpkgs.nixlore.dev>
In-Reply-To: <491472@nixpkgs.nixlore.dev>
References: <491472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491472#issuecomment-3937027161
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I've given up on getting this working on 1.10 (I don't have a Mac so testing is tricky). Now that @misuzu has mered #491510, I've updated to 1.11.0. It seems to work and `python -m argostranslate.translate` no longer tries to download the module (as far as I can tell).
