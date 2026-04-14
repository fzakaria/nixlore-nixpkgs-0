From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re-intentbuilderc: init at 1.0.1
Date: Tue, 14 Apr 2026 15:15:37 +0000
Message-ID: <509997.c4245037960@nixpkgs.nixlore.dev>
In-Reply-To: <509997@nixpkgs.nixlore.dev>
References: <509997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509997#issuecomment-4245037960
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to remind you of this section of https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package. 

> How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small. A good estimate is checking upstream issues and pull requests, or other software repositories.
>  - Library packages should have at least one dependent. If possible, that dependent should be packaged in the same PR the library is added in, as a sanity check. If it is not possible to package the dependent, a minimal test program should be added to passthru.tests.
