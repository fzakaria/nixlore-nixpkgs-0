From: "state-plumber" <state-plumber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] npins: 0.4.1 -> 0.5.0
Date: Tue, 07 Jul 2026 12:24:03 +0000
Message-ID: <538719.c4903750544@nixpkgs.nixlore.dev>
In-Reply-To: <538719@nixpkgs.nixlore.dev>
References: <538719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538719#issuecomment-4903750544
X-GitHub-Login: state-plumber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If a project is pinning nixos-26.05 as nixpkgs, and someone updates the lockfile from npins on unstable, then the lockfile is at version 8 and can not longer be updated from the "dev shell". If the latest version of npins with the breaking changes is backported, then isn't the problem solved in both directions?
