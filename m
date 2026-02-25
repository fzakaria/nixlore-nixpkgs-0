From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitmask-vpn: fix and standardize
Date: Wed, 25 Feb 2026 21:11:36 +0000
Message-ID: <493900.c3962104994@nixpkgs.nixlore.dev>
In-Reply-To: <493900@nixpkgs.nixlore.dev>
References: <493900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493900#issuecomment-3962104994
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why do the commit messages say riseup-vpn even though this is bitmask-vpn?

@dotlambda, because `bitmask-vpn` is a build helper, while `riseup-vpn` is one of the actual packages using it.
And because someone told me once to prefix commits with a package name for the CI.
