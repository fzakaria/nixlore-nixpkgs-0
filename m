From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sage
Date: Fri, 24 Jul 2026 10:52:03 +0000
Message-ID: <545171.c5069044397@nixpkgs.nixlore.dev>
In-Reply-To: <545171@nixpkgs.nixlore.dev>
References: <545171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545171#issuecomment-5069044397
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This failure was likely introduced by the new Python metadata checks in #532778. I suspect the issue is that Nixpkgs uses `pname = "sagelib"`, while upstream defines the package name as `sagemath`, causing the metadata lookup to fail.
