From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/clash-verge: relax `checkReversePath` in TUN mode
Date: Mon, 01 Jun 2026 10:52:53 +0000
Message-ID: <517118.c4591890166@nixpkgs.nixlore.dev>
In-Reply-To: <517118@nixpkgs.nixlore.dev>
References: <517118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517118#issuecomment-4591890166
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Diff LGTM, but do we really need an assertions? Would an warning be enough?

We need an assertion because enabling TUN and getting an unusable TUN mode is definitely not an expected behavior.
