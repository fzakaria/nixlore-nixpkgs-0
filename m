From: "robertjakub" <robertjakub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caldav: fix building on darwin
Date: Sat, 04 Jul 2026 22:52:33 +0000
Message-ID: <538501.c4884055212@nixpkgs.nixlore.dev>
In-Reply-To: <538501@nixpkgs.nixlore.dev>
References: <538501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538501#issuecomment-4884055212
X-GitHub-Login: robertjakub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### `aarch64-darwin`
> ❌ 3 packages failed to build:
> * calendar-cli
> * python313Packages.caldav
> * python314Packages.caldav

This is unexpected... The build completes successfully on my local machine, but it appears that `__darwinAllowLocalNetworking` is not being respected on the review-gha environment.
