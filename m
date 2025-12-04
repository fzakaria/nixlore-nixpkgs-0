From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] micromamba: simplify by copying executable from mamba-cpp
Date: Thu, 04 Dec 2025 11:05:25 +0000
Message-ID: <465610.c3611566623@nixpkgs.nixlore.dev>
In-Reply-To: <465610@nixpkgs.nixlore.dev>
References: <465610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465610#issuecomment-3611566623
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still fails to build on 25.11, but I'm not sure this is acceptable to backport as micromamba in 25.11 is stuck on 1.5.x while this bumps it to 2.3.x. On the other hand, no 25.11 user could possibly be using micromamba due to the build failure at the moment so backporting this and effectively bumping it to 2.3.x on stable is probably fine.
