From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ceph 19.2.3
Date: Wed, 30 Jul 2025 00:58:52 +0000
Message-ID: <429445.c3134540395@nixpkgs.nixlore.dev>
In-Reply-To: <429445@nixpkgs.nixlore.dev>
References: <429445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429445#issuecomment-3134540395
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Credit where credit is due; that'd be way too much rebuilding for me right now, tip of the hat to you.

@benaryorg That only rebuilds `snappy`, `arrow-cpp` and `ceph` (on the machine I test this, a `ceph` build takes 45 minutes).
