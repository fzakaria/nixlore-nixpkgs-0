From: "Mrmaxmeier" <Mrmaxmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitbutler: 0.15.10 -> 0.18.8
Date: Tue, 10 Feb 2026 21:25:06 +0000
Message-ID: <473706.c3880793301@nixpkgs.nixlore.dev>
In-Reply-To: <473706@nixpkgs.nixlore.dev>
References: <473706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473706#issuecomment-3880793301
X-GitHub-Login: Mrmaxmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 0.19.0 and 0.19.1 releases depend on unreleased changes in `gix-testtools` from git, which we could only pull in with https://github.com/NixOS/nixpkgs/pull/387337 since the crate is also a crates.io dependency of other `gix` crates.
I'll bump this PR once `gix-testtools` > `v0.18.0` is out.
