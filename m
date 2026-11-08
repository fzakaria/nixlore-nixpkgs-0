From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/59] treewide: remove redundant structuredAttrs from Python packages
Date: Sun, 08 Nov 2026 01:12:27 +0000
Message-ID: <584769.c6715474547@nixpkgs.nixlore.dev>
In-Reply-To: <584769@nixpkgs.nixlore.dev>
References: <584769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584769#issuecomment-6715474547
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hopefully the last fixup before #564651
> 
> Is nixpkgs-vet still requires structured attrs and strictDeps = true for every new package? If so, it should be fixed

It does, but it doesn't look for the literal attributes in each separate package definition, it just requires that the final result has both enabled, and the `buildPython*` builders now do that automatically.
