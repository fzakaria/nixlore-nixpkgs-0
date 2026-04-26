From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: remove xcbuild build time dependency, part 2
Date: Sun, 26 Apr 2026 07:06:48 +0000
Message-ID: <513342.r4176645784@nixpkgs.nixlore.dev>
In-Reply-To: <513342@nixpkgs.nixlore.dev>
References: <513342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513342#pullrequestreview-4176645784
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Numpy changes look good I guess, but the commit message prefix being `python312Packages.` seems wrong to me - should be `python31{3,4}Packages.` nowadays, or simply `python3.pkgs.` is OK too.
