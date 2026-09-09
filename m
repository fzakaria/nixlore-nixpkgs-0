From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wagtail: Improper permission handling when comparing revisions
Date: Wed, 09 Sep 2026 00:10:27 +0000
Message-ID: <519395.c5593708419@nixpkgs.nixlore.dev>
In-Reply-To: <519395@nixpkgs.nixlore.dev>
References: <519395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519395#issuecomment-5593708419
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is fixed in `python3Packages.wagtail` 7.0.7 / 7.3.2 / 7.4 (per branch) and the latest bumps are to 7.4.3 by 5965cf4f6210 on master and 7.4.1 by cbc98a9ec1cd on release-26.05, both in the channels now, so closing this (also this was filed against nixos-25.11 which is EOL now). reopen if i've missed something
