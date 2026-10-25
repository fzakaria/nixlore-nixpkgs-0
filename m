From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renpy: use cacert bundle instead of vendored CA file
Date: Sun, 25 Oct 2026 08:25:29 +0000
Message-ID: <578587.c6395379434@nixpkgs.nixlore.dev>
In-Reply-To: <578587@nixpkgs.nixlore.dev>
References: <578587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578587#issuecomment-6395379434
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I just realized that you should use cp instead of ln because the distributed renpy is intended to be distributed to end users (outside nix). Having a symlink to the nix store does not make sense here.
