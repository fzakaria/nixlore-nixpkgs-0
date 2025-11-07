From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] container: 0.5.0 -> 0.6.0
Date: Fri, 07 Nov 2025 12:15:41 +0000
Message-ID: <459430.c3502232369@nixpkgs.nixlore.dev>
In-Reply-To: <459430@nixpkgs.nixlore.dev>
References: <459430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459430#issuecomment-3502232369
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks @iedame, sorry not familiar with the project...which is the correct way to calculate sha256? I tried twice already.

No worries, welcome!

Easiest way might be to set hash like this and try to build it once:

hash = lib.fakeHash;

The hash mismatch error will display the correct hash.
