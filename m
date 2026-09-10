From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-26.05] bruno: 3.3.0 -> 4.0.0
Date: Thu, 10 Sep 2026 15:38:34 +0000
Message-ID: <560961.c5621324738@nixpkgs.nixlore.dev>
In-Reply-To: <560961@nixpkgs.nixlore.dev>
References: <560961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560961#issuecomment-5621324738
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that, we should hold off on this backport. Once Bruno does fix the CVE it is possible they release a security patch in the `3.x.x` versions which would be a better fit for the stable nixpkgs release than backporting 4.x which contains some relatively minor but definitely real breaking changes.
