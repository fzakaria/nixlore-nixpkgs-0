From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/uwsm: set default for waylandCompositors
Date: Sun, 04 Jan 2026 13:07:44 +0000
Message-ID: <474174.c3708072420@nixpkgs.nixlore.dev>
In-Reply-To: <474174@nixpkgs.nixlore.dev>
References: <474174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474174#issuecomment-3708072420
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, the `NO_UWSM` cmake flag has to be set to `false` or `!withSystemd`. I'll do that after we decide what to do with the session files when no display manager is enabled.
