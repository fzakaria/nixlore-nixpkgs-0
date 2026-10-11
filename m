From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] pythonPackages.*: remove redundant structuredAttrs
Date: Sun, 11 Oct 2026 22:29:20 +0000
Message-ID: <572961.c6114606381@nixpkgs.nixlore.dev>
In-Reply-To: <572961@nixpkgs.nixlore.dev>
References: <572961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572961#issuecomment-6114606381
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Adapted those commit messages and checked that the `geoarrow` commit actually stripped from a Python derivation.

`pleroma-bot` should probably just be moved to `by-name` at some point? I'm not sure why it's a `buildPythonPackage` and not a `buildPythonApplication`.
