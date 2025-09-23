From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpkg: fix build on case-insensitive filesystems; add install check
Date: Tue, 23 Sep 2025 22:44:31 +0000
Message-ID: <445168.c3325788344@nixpkgs.nixlore.dev>
In-Reply-To: <445168@nixpkgs.nixlore.dev>
References: <445168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445168#issuecomment-3325788344
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, you can set `leaveDotGit` on the fetcher, and then `postFetch` can check out the appropriate files; you just have to make sure to `rm -r .git` at the end to ensure reproducibility.
