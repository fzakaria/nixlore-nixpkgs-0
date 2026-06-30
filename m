From: "David-Moody" <David-Moody@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextflow: 25.10.2 -> 26.04.4
Date: Tue, 30 Jun 2026 17:21:17 +0000
Message-ID: <535746.c4846157990@nixpkgs.nixlore.dev>
In-Reply-To: <535746@nixpkgs.nixlore.dev>
References: <535746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535746#issuecomment-4846157990
X-GitHub-Login: David-Moody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`strictDeps = true;`

Breaks the test build that Ofborg is running.

Confirmed that running `nix-build -A nextflow.tests` locally. Other changes are ok.

I'm removing strictDeps for now, and can be revisited later.
