From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Idea: Split moreutils into separate packages
Date: Fri, 02 Jan 2026 17:13:25 +0000
Message-ID: <469882.c3705831181@nixpkgs.nixlore.dev>
In-Reply-To: <469882@nixpkgs.nixlore.dev>
References: <469882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469882#issuecomment-3705831181
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> moreutils' `parallel` conflicts with GNU Parallel, and the debugging+workaround is non-trivial

We have `meta.priority` for this, which moreutils currently doesn't appear to be using.

> Similar to how other compound packages (like coreutils and GNOME) have variants or partial packages

Not really? We don't do one output or package per coreutils program.  We do program-specific outputs in certain situations where it's demonstrably helpful (e.g. util-linux), but usually with a much stronger justification than this.
