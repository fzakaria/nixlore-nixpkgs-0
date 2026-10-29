From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Vendored copies of system libraries in Rust crates
Date: Thu, 29 Oct 2026 21:02:15 +0000
Message-ID: <570943.c6508246247@nixpkgs.nixlore.dev>
In-Reply-To: <570943@nixpkgs.nixlore.dev>
References: <570943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570943#issuecomment-6508246247
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When pulling zstd in for python packages, you will need to pull from `pkgsHostTarget.zstd` (or equivalent) as the zstd input in the python package set is the python zstd module.
