From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx: 1.30.0 -> 1.30.1, nginxMainline: 1.29.7 -> 1.31.0
Date: Wed, 13 May 2026 21:59:44 +0000
Message-ID: <519893.c4445530308@nixpkgs.nixlore.dev>
In-Reply-To: <519893@nixpkgs.nixlore.dev>
References: <519893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519893#issuecomment-4445530308
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested `nginx.tests` and `nginxMainline.tests` on aarch64-linux and x86_64-linux.

One test fails on aarch64-linux due to selenium not finding geckodriver. Will submit a fix shortly, but this is unrelated to this change.
