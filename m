From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elinks: build with meson
Date: Fri, 08 May 2026 18:57:15 +0000
Message-ID: <515347.c4409068583@nixpkgs.nixlore.dev>
In-Reply-To: <515347@nixpkgs.nixlore.dev>
References: <515347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515347#issuecomment-4409068583
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came here because this is linked from https://github.com/NixOS/nixpkgs/issues/513546 as a fix for building elinks, and elinks is part of my NixOS closure apparently (via NixOS manpages), which means it blocks me from upgrading (and I presume eventually the NixOS release process).

First impression is "great, someone already has a fix!", second impression is

* Why is `{libcss, libdom}: set propagatedBuildInputs` part of this PR -- there's no explanation in the git commit.
* Why does `elinks: build with meson` do so many seemingly unrelated things? Like splitting package in multiple outputs, changing the license, adding more build inputs etc. I would like to see some motivation in the git commit message, at least "this fixes the build", but when doing all the extra stuff in the same commit, I think it deserves a word or two (or factor it out in a separate commit/PR).
