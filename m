From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libraspberrypi: 0-unstable-2022-06-16 -> 0-unstable-2024-12-23
Date: Sat, 11 Oct 2025 16:36:16 +0000
Message-ID: <449772.c3393483641@nixpkgs.nixlore.dev>
In-Reply-To: <449772@nixpkgs.nixlore.dev>
References: <449772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449772#issuecomment-3393483641
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't notice you also were working on fixing the cmake4 issue
We prefer to use `patches` (or `substituteInPlace`) instead of cmake flags, for ease of futur debugging https://github.com/NixOS/nixpkgs/issues/445447#issuecomment-3379658679

But since the original repo got archived, there's an argument for the cmake flag, so let's leave it up to maintainers
