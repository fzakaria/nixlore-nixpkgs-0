From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: fix for Linux 6.1.y
Date: Wed, 17 Dec 2025 17:57:52 +0000
Message-ID: <471732.c3666519587@nixpkgs.nixlore.dev>
In-Reply-To: <471732@nixpkgs.nixlore.dev>
References: <471732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471732#issuecomment-3666519587
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not a full revert.  As I already explained the generated config is the same, except where it was broken before.  Setting `GOOGLE_FIRMWARE = yes` was all you actually needed to do.
