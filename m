From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/beszel-agent: Enable systemd monitoring
Date: Mon, 02 Feb 2026 14:18:28 +0000
Message-ID: <461327.c3835412189@nixpkgs.nixlore.dev>
In-Reply-To: <461327@nixpkgs.nixlore.dev>
References: <461327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461327#issuecomment-3835412189
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyways, there are many solutions to this problem, but we need to choose one and implement it in this module (or it will never get merged). Imo turning off `DynamicUser` is the easiest one. Opinions?
