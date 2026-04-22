From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-oneapi.base: add stdenv / compiler wrapper
Date: Wed, 22 Apr 2026 13:36:13 +0000
Message-ID: <512223.c4296655625@nixpkgs.nixlore.dev>
In-Reply-To: <512223@nixpkgs.nixlore.dev>
References: <512223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512223#issuecomment-4296655625
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is quite interesting; the `grep mkl-` should fail if no libs are found, thus aborting the entire build process. It's pretty weird that this is not the case

It'll fail in isolation, but `$(false)` does not fail and just exits cleanly with no output. `$()` seems to swallow any errors silently
