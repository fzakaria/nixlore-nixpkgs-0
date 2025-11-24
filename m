From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmcl: 3.6.18 -> 3.7.6
Date: Mon, 24 Nov 2025 14:08:09 +0000
Message-ID: <456356.c3570963037@nixpkgs.nixlore.dev>
In-Reply-To: <456356@nixpkgs.nixlore.dev>
References: <456356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456356#issuecomment-3570963037
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it LGTM, thanks for your contribution!

But HMCL has released 3.7.6, and the issue is that it introduced a tool called terracotta (#456495). This tool is downloaded automatically by HMCL, and the behavior cannot be disabled. Although I opened [another PR](https://github.com/NixOS/nixpkgs/pull/457286) to build HMCL from source and patch it, I can't move forward because of this: https://github.com/NixOS/nixpkgs/pull/457286#discussion_r2483725487.
