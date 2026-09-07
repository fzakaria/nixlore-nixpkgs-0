From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] immich: 2.7.5 -> 3.0.1
Date: Mon, 07 Sep 2026 06:01:39 +0000
Message-ID: <539560.c5565775923@nixpkgs.nixlore.dev>
In-Reply-To: <539560@nixpkgs.nixlore.dev>
References: <539560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539560#issuecomment-5565775923
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The immich 2.7.5 that's in 26.05 currently is now marked insecure ( https://github.com/NixOS/nixpkgs/pull/559289), so backporting v3 won't break things more than they currently are. It might be nicer to put it under a different attribute to require user opt-in, but that would complicate further backporting.
