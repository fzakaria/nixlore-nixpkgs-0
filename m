From: "dnncha" <dnncha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotmatch: init at 0.2.2
Date: Sat, 22 Aug 2026 14:47:33 +0000
Message-ID: <555413.c5380988349@nixpkgs.nixlore.dev>
In-Reply-To: <555413@nixpkgs.nixlore.dev>
References: <555413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555413#issuecomment-5380988349
X-GitHub-Login: dnncha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current PR run is green across nixpkgs-vet, parsing, treefmt, x86_64-linux/aarch64-linux/aarch64-darwin evaluation, package build, and the comparison job.\n\nThe earlier evaluation issues were corrected in commits 5d180b66 (Python argument) and 2899bf77 (structured attributes). The expression currently evaluates against the published DotMatch 0.2.2 PyPI source distribution. Please review when convenient; I am happy to adjust the expression to Nixpkgs conventions.
