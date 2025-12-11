From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libqb: 2.0.8 -> 2.0.9, modernize, fixes hash mismatch
Date: Thu, 11 Dec 2025 10:22:00 +0000
Message-ID: <468102.c3641241687@nixpkgs.nixlore.dev>
In-Reply-To: <468102@nixpkgs.nixlore.dev>
References: <468102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468102#issuecomment-3641241687
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> add `src.postFetch` as requested in [#469725 (review)](https://github.com/NixOS/nixpkgs/pull/469725#pullrequestreview-3564726248)

~Done, I think?~ (EDIT: nope, broke something) Is it safe to leave https://github.com/ClusterLabs/libqb/blob/e8dc81b6e8883f2d1916ac066c62e8a3d3353dc9/configure.ac#L822-L852 as-is?
