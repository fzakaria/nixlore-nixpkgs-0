From: "awebeer256" <awebeer256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add marktext tkaixiang
Date: Thu, 05 Feb 2026 02:49:05 +0000
Message-ID: <484102.c3850775952@nixpkgs.nixlore.dev>
In-Reply-To: <484102@nixpkgs.nixlore.dev>
References: <484102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484102#issuecomment-3850775952
X-GitHub-Login: awebeer256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe `nixpkgs` policy is that packages must be built from source if possible. From [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), at the bottom of the bulleted list which is at the top of the "Quick Start to Adding a Package" section:

> - Source-available software should be built from source where possible. Binary blobs risk supply chain attacks and vendored outdated libraries.

The original Marktext is MIT-licensed, which is a subset of source-available, and it looks like this fork is fully MIT as well.

So: is there a reason we can't build it from source?
