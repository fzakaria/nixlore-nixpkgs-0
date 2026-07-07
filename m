From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] npins: 0.4.1 -> 0.5.0
Date: Tue, 07 Jul 2026 13:32:52 +0000
Message-ID: <538719.c4904372383@nixpkgs.nixlore.dev>
In-Reply-To: <538719@nixpkgs.nixlore.dev>
References: <538719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538719#issuecomment-4904372383
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If a project is pinning nixos-26.05 as nixpkgs, and someone updates the lockfile from npins on unstable

Why would someone do that? If there is a dev shell, it is to be used, together with the tools and versions it provides.

Breaking changes in npins can be really subtle, see https://github.com/andir/npins/issues/242
