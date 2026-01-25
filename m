From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3.pkgs.{numpy: 2.3.5 -> 2.4.1, scipy: 1.16.3 -> 1.17.0}
Date: Sun, 25 Jan 2026 11:16:01 +0000
Message-ID: <477443.c3796456556@nixpkgs.nixlore.dev>
In-Reply-To: <477443@nixpkgs.nixlore.dev>
References: <477443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477443#issuecomment-3796456556
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the note. I'm not sure how to find out which more packages are broken similarly to Numba, but Numba's fix indeed wasn't trivial and it is available here:

- https://github.com/NixOS/nixpkgs/pull/483612

Tested when this PR was merged to branch `master`.
