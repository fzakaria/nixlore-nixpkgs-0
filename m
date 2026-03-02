From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.fetchgit.withGitConfig: fix evaluation in cross
Date: Mon, 02 Mar 2026 01:39:51 +0000
Message-ID: <494233.c3981560502@nixpkgs.nixlore.dev>
In-Reply-To: <494233@nixpkgs.nixlore.dev>
References: <494233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494233#issuecomment-3981560502
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change is just meant to fix evaluation, so I could run `nix-env -qaP --argstr crossSystem x86_64-cygwin`.  Reverting that commit will also fix evaluation, so I'm happy either way.
