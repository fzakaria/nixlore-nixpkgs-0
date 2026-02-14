From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: move env variable(s) into env for structuredAttrs
Date: Sat, 14 Feb 2026 12:25:24 +0000
Message-ID: <488866.c3901822238@nixpkgs.nixlore.dev>
In-Reply-To: <488866@nixpkgs.nixlore.dev>
References: <488866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488866#issuecomment-3901822238
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`midivisualizer`, `obs-studio-plugins` packages and `python314Packages.sss` are broken on Hydra.

I had a test failure in `perlPackages.SpamAssassin` (currently waiting on Hydra) which caused the other failures.
