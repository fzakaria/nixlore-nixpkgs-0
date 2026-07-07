From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zodb: relax setuptools version requirement
Date: Tue, 07 Jul 2026 18:12:08 +0000
Message-ID: <539339.c4907042676@nixpkgs.nixlore.dev>
In-Reply-To: <539339@nixpkgs.nixlore.dev>
References: <539339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539339#issuecomment-4907042676
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand it doesn't actually use the deprecated features which would require pinning it to 80. Pinning it to 80 would require more triage later when we finally do decide to delete the old version. Unpinning makes it very explicit it doesn't need to be setuptools 80, and will also fail at build time once upstream changes their pin here. Unpinning is imo less of a maintenance burden in the future.
