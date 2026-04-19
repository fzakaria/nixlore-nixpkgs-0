From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libiconvReal: make default on Darwin
Date: Sun, 19 Apr 2026 19:47:15 +0000
Message-ID: <511070.c4276680845@nixpkgs.nixlore.dev>
In-Reply-To: <511070@nixpkgs.nixlore.dev>
References: <511070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511070#issuecomment-4276680845
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There appears to be a (trivial) diff between the patch source and the vendored patch:

I changed it to use `fetchurl`. If I’m going to be setting `patchFlags` to `-p0` anyway, then I might as well do that. The original reason for vendoring was that I can’t use `fetchpatch2` (e.g., with `extraPrefix`) because it causes an infinite recursion in the Darwin stdenv bootstrap.
