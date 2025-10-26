From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kismet: 2023-07-R2 -> 2025-09-R1 (+test fix)
Date: Sun, 26 Oct 2025 00:35:32 +0000
Message-ID: <455673.c3447897559@nixpkgs.nixlore.dev>
In-Reply-To: <455673@nixpkgs.nixlore.dev>
References: <455673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455673#issuecomment-3447897559
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CC @hsjobeki - we do some rather complex things with typechecking in the Kismet module - note the [docs](https://search.nixos.org/options?channel=25.05&show=services.kismet.settings&query=kismet).

This may be a counterindication for applying https://github.com/NixOS/nixpkgs/commit/70ab11c2f2ed1c8375da40d891f428139146a05d because we actually expect the typecheck to happen prior to the merge here so I "deoptimized" it for this module. Any other ways to suppress the usage of v2?
