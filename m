From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Thu, 15 Oct 2026 08:33:55 +0000
Message-ID: <543078.c6187947601@nixpkgs.nixlore.dev>
In-Reply-To: <543078@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#issuecomment-6187947601
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like I can't run this interactively as non-root?

Correct, but that's not because of the changes from this PR.
(https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py#L173) it's the normal systemd nspawn behavior
