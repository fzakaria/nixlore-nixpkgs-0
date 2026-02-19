From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: enable on darwin
Date: Thu, 19 Feb 2026 12:03:29 +0000
Message-ID: <477359.c3926830668@nixpkgs.nixlore.dev>
In-Reply-To: <477359@nixpkgs.nixlore.dev>
References: <477359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477359#issuecomment-3926830668
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the build of Qt 6 on Darwin, FWIW. I am inclined to revert for now until we can ensure that platform availability guards on `wayland` aren’t breaking software that doesn’t expect to be compiling for Wayland on macOS, which is probably the majority of software that supports Wayland. Working with upstream will help with that.
