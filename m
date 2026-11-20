From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chickenPackages_6.chicken: 6.0.0 -> 6.1.0
Date: Fri, 20 Nov 2026 06:12:50 +0000
Message-ID: <587760.c7032031151@nixpkgs.nixlore.dev>
In-Reply-To: <587760@nixpkgs.nixlore.dev>
References: <587760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587760#issuecomment-7032031151
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, I see a different syntax.  These should work well for such cases:
```
subcommands:
    rev                 review a change in the local pull request repository
    wip                 review the uncommitted changes in the working tree
```
(for a single commit or uncommitted diff, at least)
