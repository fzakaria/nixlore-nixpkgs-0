From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPythonPackage: mark unsupported interpreter with `meta.problems.unsupportedPython`
Date: Mon, 05 Oct 2026 18:22:55 +0000
Message-ID: <540720.c6000509907@nixpkgs.nixlore.dev>
In-Reply-To: <540720@nixpkgs.nixlore.dev>
References: <540720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540720#issuecomment-6000509907
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we have many instances where `disabled` is overridden in Nixpkgs, or does this only affect out-of-tree users?

I assume we'd consider overriding `disabled` to be part of the "unstable" `overrideAttrs` API that we're breaking anyway? Based on that assumption, I'm personally happy for a sufficiently loud (but helpful) error to point users in the right direction instead of adding unnecessary complexity for a compatibility shim.
