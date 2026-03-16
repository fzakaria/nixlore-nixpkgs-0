From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pocket-id: add delay between restarts
Date: Mon, 16 Mar 2026 08:26:54 +0000
Message-ID: <497937.c4065937620@nixpkgs.nixlore.dev>
In-Reply-To: <497937@nixpkgs.nixlore.dev>
References: <497937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497937#issuecomment-4065937620
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/pocket-id/pocket-id/issues/1274 for upstream discussion about this problem. It seems that pocket-id does not release its locks when restarted by systemd.
