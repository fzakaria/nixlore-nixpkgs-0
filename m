From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: build release-checks during ci
Date: Thu, 05 Nov 2026 18:35:43 +0000
Message-ID: <583710.r5790052006@nixpkgs.nixlore.dev>
In-Reply-To: <583710@nixpkgs.nixlore.dev>
References: <583710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583710#pullrequestreview-5790052006
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I understand this change, this will only build release-checks on x86_64-linux. To actually do the same as Hydra, we would need to build them on all supported systems.

The check itself is quite slow, I worry a bit about increasing CI time too much with this PR.
