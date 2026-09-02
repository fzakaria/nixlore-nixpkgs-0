From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.hatchling: 1.31.0 -> 1.32.0
Date: Wed, 02 Sep 2026 11:20:32 +0000
Message-ID: <554653.c5508724481@nixpkgs.nixlore.dev>
In-Reply-To: <554653@nixpkgs.nixlore.dev>
References: <554653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554653#issuecomment-5508724481
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The prevailing pattern for this seems to be to use `overridePythonAttrs` instead of `override`, in combination with either a `self` let binding or passing itself as a function argument.
Since the latter already has two patterns in use I don't care so much about it, but maybe this should use `overridePythonAttrs` for consistency with many other Python packages?
