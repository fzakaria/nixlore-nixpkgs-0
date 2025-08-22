From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actions/checkout: use single tmpfs with subfolders
Date: Fri, 22 Aug 2025 10:12:17 +0000
Message-ID: <435806.c3213843562@nixpkgs.nixlore.dev>
In-Reply-To: <435806@nixpkgs.nixlore.dev>
References: <435806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435806#issuecomment-3213843562
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I double checked that all checkout times are still ~10s, i.e. they happen on tmpfs. No instances missed, no failures in my fork, nor in the pull_request trigger here. Whether it fixes the problem on darwin or not, can't be told from the results of this PR, because the failure appears only randomly. But conceptually this should 100% work, the problem is well understood and fixed that way.
