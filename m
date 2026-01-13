From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cygwin: add a system builder with a working nix
Date: Tue, 13 Jan 2026 15:31:09 +0000
Message-ID: <447520.c3744988988@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520#issuecomment-3744988988
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Probably best to switch this to staging...

It's not a mass-rebuild outside of cygwin.  This is the set of changes initialising the cygwin stdenv, so it's always going to be a mass-rebuild on cygwin itself.

We don't currently have any sort of stable cygwin branch, but I think it's too immature for that.  If you want stability it's best to just stick with a particular commit from this branch.
