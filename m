From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libblake3: fix cygwin build
Date: Sun, 07 Dec 2025 17:41:44 +0000
Message-ID: <468273.c3622655460@nixpkgs.nixlore.dev>
In-Reply-To: <468273@nixpkgs.nixlore.dev>
References: <468273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468273#issuecomment-3622655460
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what error were you seeing when building onetbb? in particular i'm wondering if the [simple fix](https://github.com/NixOS/nixpkgs/pull/468552) for `pkgsStatic.onetbb` could also be made to apply for the cygwin build.

Looks like it currently supports mingw but not cygwin, so there are a bunch of things that need to be adjusted in the build scripts to get it to compile and link.

I'm sure it's doable, but it's probably still best to disable it for now.
