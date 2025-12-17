From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] uv: 0.9.17 -> 0.9.18
Date: Wed, 17 Dec 2025 14:05:29 +0000
Message-ID: <471547.c3665519023@nixpkgs.nixlore.dev>
In-Reply-To: <471547@nixpkgs.nixlore.dev>
References: <471547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471547#issuecomment-3665519023
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the failed test here `workspace_install_hooks` is different from that of https://github.com/NixOS/nixpkgs/pull/471672, which is `init_nonexistent_repo`.
