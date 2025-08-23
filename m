From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lixPackageSets.git: 2.94.0-pre-20250807_8bbd5e1d0df9 -> 2.94.0-pre-20250815_86303ffb057e
Date: Sat, 23 Aug 2025 12:06:00 +0000
Message-ID: <434186.c3216812062@nixpkgs.nixlore.dev>
In-Reply-To: <434186@nixpkgs.nixlore.dev>
References: <434186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434186#issuecomment-3216812062
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not love the toml11 situation, as there seems to be a bit of a deadlock between nixpkgs and Lix (and Nix) here. For this reason I have suggested on the update PR to keep the old version around in parallel https://github.com/NixOS/nixpkgs/pull/430607#issuecomment-3216806412 so that hopefully the horrible workaround patch to get things building but keep them buggy is short-lived.
