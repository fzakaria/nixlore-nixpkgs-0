From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh: sigsuspend autoconf probe fails in new darwin stdenv sandbox
Date: Mon, 27 Apr 2026 03:14:44 +0000
Message-ID: <513543.c4323902734@nixpkgs.nixlore.dev>
In-Reply-To: <513543@nixpkgs.nixlore.dev>
References: <513543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513543#issuecomment-4323902734
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Backporting [zsh-users/zsh@8dd271f](https://github.com/zsh-users/zsh/commit/8dd271fdec526241ad3ed9c7f2641127a939893c) seems fine. Can `includes = [ "configure.ac" ];` if the rest doesn’t apply cleanly.

`includes = [ "configure.ac" ];` still won't work and I think we can just set `zsh_cv_sys_sigsuspend=true` (if that works) instead of vendoring a patch.
