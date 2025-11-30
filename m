From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eb-garamond: disable ttfautohint's GUI
Date: Sun, 30 Nov 2025 17:44:59 +0000
Message-ID: <463023.c3592943510@nixpkgs.nixlore.dev>
In-Reply-To: <463023@nixpkgs.nixlore.dev>
References: <463023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463023#issuecomment-3592943510
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There have been some changes to Python and PYTHONPATH in nixpkgs, the last of which has not yet landed in master. I expect this last one to fix this package's build by itself. If not, I will adapt the suggested change.
