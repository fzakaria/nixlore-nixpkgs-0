From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nats-server: 2.14.2 -> 2.14.3
Date: Mon, 03 Aug 2026 10:21:09 +0000
Message-ID: <536740.c5165134321@nixpkgs.nixlore.dev>
In-Reply-To: <536740@nixpkgs.nixlore.dev>
References: <536740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536740#issuecomment-5165134321
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This upgrade includes security fixes #539867, could someone handle the backports of #527276 and this one to 26.05?

Backport to 26.05 is available in #548749. It includes #527276 and updates nats-server through 2.14.4.
