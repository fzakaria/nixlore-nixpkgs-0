From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] pythonPackages.*: remove redundant structuredAttrs
Date: Mon, 12 Oct 2026 11:25:47 +0000
Message-ID: <572961.c6123310808@nixpkgs.nixlore.dev>
In-Reply-To: <572961@nixpkgs.nixlore.dev>
References: <572961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572961#issuecomment-6123310808
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But then I'd expect `pleroma-bot` with `buildPythonPackage` to live in `python3Packages` as a library and have the program at top level via `toPythonApplication`.
