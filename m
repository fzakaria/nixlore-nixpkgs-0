From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add optional BrlAPI support
Date: Mon, 13 Jul 2026 16:06:31 +0000
Message-ID: <541371.c4960001479@nixpkgs.nixlore.dev>
In-Reply-To: <541371@nixpkgs.nixlore.dev>
References: <541371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541371#issuecomment-4960001479
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that's the way to go given how the rest of the QEMU package works.  You will need to update the base branch to staging-nixos since changes to (default) QEMU rebuild all NixOS tests.  (It just means it'll get batched with other similar changes and take a few extra days to get to unstable.)
