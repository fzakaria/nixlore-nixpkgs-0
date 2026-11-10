From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvtop: 3.3.2 -> 3.4.0, merge nvtopPackages into a single package
Date: Tue, 10 Nov 2026 17:44:06 +0000
Message-ID: <586196.c6774709230@nixpkgs.nixlore.dev>
In-Reply-To: <586196@nixpkgs.nixlore.dev>
References: <586196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586196#issuecomment-6774709230
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've introduced package splitting for AMD/CUDA precisely because I didn't want to pull in cuda stuff for my AMD PC. If the tech allows now to dynamically load libs in runtime that's great.
