From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] nixos/ups: run killpower driver as root
Date: Fri, 21 Aug 2026 19:10:04 +0000
Message-ID: <553713.r4996569948@nixpkgs.nixlore.dev>
In-Reply-To: <553713@nixpkgs.nixlore.dev>
References: <553713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553713#pullrequestreview-4996569948
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested.

On my system it actually works with or without this patch (UPS shuts down correctly). But this one line stops showing up after applying this PR:

Can't chdir to /var/lib/nut (but we do not require that to force shutdown): Permission denied

Reviewed-by: bjornfor <bjornfor@users.noreply.github.com>
