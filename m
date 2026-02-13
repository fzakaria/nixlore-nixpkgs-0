From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.specfile: 0.38.0 -> 0.39.0
Date: Fri, 13 Feb 2026 16:52:43 +0000
Message-ID: <490068.r3798349200@nixpkgs.nixlore.dev>
In-Reply-To: <490068@nixpkgs.nixlore.dev>
References: <490068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490068#pullrequestreview-3798349200
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hash isn't always reproducible because of https://github.com/packit/specfile/blob/main/.gitattributes#L2.
Please delete `.git_archival.txt` in `postFetch`, as does e.g. pikepdf.
