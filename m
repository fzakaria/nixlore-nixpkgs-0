From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nltk Vulnerable to Cross-site Scripting
Date: Tue, 08 Sep 2026 22:50:29 +0000
Message-ID: <502529.c5592958756@nixpkgs.nixlore.dev>
In-Reply-To: <502529@nixpkgs.nixlore.dev>
References: <502529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502529#issuecomment-5592958756
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is fixed in `python3Packages.nltk` 3.9.4 and the latest bumps are to 3.10.3 by 5501dcbf26cc on master and 3.9.4 by efa477f5626e on release-26.05, both in the channels now, so closing this (also this was filed against nixos-25.11 which is EOL now). reopen if i've missed something
