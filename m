From: "locnide" <locnide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] zotero: 7.0.30 -> 8.0.2, build from source
Date: Thu, 29 Jan 2026 15:36:06 +0000
Message-ID: <483099.c3818454533@nixpkgs.nixlore.dev>
In-Reply-To: <483099@nixpkgs.nixlore.dev>
References: <483099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483099#issuecomment-3818454533
X-GitHub-Login: locnide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to run the 8.0.1 from bin package by taking a fix from here: https://github.com/NixOS/nixpkgs/pull/409474/changes#diff-d02306202dbbb50dda8b482d21014a5a4a34666f6eff84df3fb2fc45a1b0dc05R106-R126 (see https://github.com/NixOS/nixpkgs/pull/409474#issuecomment-2898648383)

And it shows menus.

(it also sometimes segfault but I didn’t investigate further since I only wanted to test menus)

---

Also, I saw that the libGL (also named libglvnd) package is excluded from darwin builds in firefox. Maybe it should be the same here when added ?
