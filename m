From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh: sigsuspend autoconf probe fails in new darwin stdenv sandbox
Date: Mon, 27 Apr 2026 02:23:37 +0000
Message-ID: <513543.c4323770254@nixpkgs.nixlore.dev>
In-Reply-To: <513543@nixpkgs.nixlore.dev>
References: <513543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513543#issuecomment-4323770254
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backporting https://github.com/zsh-users/zsh/commit/8dd271fdec526241ad3ed9c7f2641127a939893c seems fine. Can `includes = [ "configure.ac" ];` if the rest doesn’t apply cleanly.
