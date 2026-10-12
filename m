From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmux: 3.7c -> 3.8
Date: Mon, 12 Oct 2026 00:38:29 +0000
Message-ID: <573003.c6115694852@nixpkgs.nixlore.dev>
In-Reply-To: <573003@nixpkgs.nixlore.dev>
References: <573003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573003#issuecomment-6115694852
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @jmbaur! Superseded by #573028. It keeps your tmux bump commit (with your authorship) and, rather than disabling the libtmux tests that fail with tmux 3.8, updates libtmux to 0.62.0 and backports the tmux 3.8 fixes from tmux-python/libtmux#758, so the whole suite passes. One of those fixes is in the library itself: `Hooks` breaks on 3.8's `show-hooks` output. It also relaxes tmuxp's libtmux pin and adds a release note for 3.8's new defaults.

_I drafted this comment with Claude Code (Claude Opus 5.5) and reviewed it before posting._
