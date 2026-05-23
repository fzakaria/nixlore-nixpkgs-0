From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: 3.51.2 -> 3.53.1
Date: Sat, 23 May 2026 05:40:13 +0000
Message-ID: <519724.c4524303306@nixpkgs.nixlore.dev>
In-Reply-To: <519724@nixpkgs.nixlore.dev>
References: <519724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519724#issuecomment-4524303306
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previous update attempt at https://github.com/NixOS/nixpkgs/pull/497715#issuecomment-4018513054 noticed that `tinysparql` failed due to increased precision of floating points output: Upstream report: https://gitlab.gnome.org/GNOME/tinysparql/-/work_items/496

I suspect that `tinysparql` fails tests in `staging` now.
