From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.certbot-nginx: fix build
Date: Tue, 24 Mar 2026 19:02:54 +0000
Message-ID: <502902.r4001622144@nixpkgs.nixlore.dev>
In-Reply-To: <502902@nixpkgs.nixlore.dev>
References: <502902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502902#pullrequestreview-4001622144
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- This also fixes the build of `python314Packages.certbot-nginx` (tested on `x86_64-linux`)
- Verified that all of `python3{12,13,14}Packages.certbot-nginx` build on `x86_64-linux`
- See the nixpkgs-review result for build results on other platforms

Thank you!

Reviewed-by: thunze <thunze@users.noreply.github.com>
