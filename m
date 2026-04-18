From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: fix incorrect CPU compatibility claims in isCompatible
Date: Sat, 18 Apr 2026 07:44:24 +0000
Message-ID: <509796.c4273158402@nixpkgs.nixlore.dev>
In-Reply-To: <509796@nixpkgs.nixlore.dev>
References: <509796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509796#issuecomment-4273158402
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Keep one-directional aarch64->armv8a only.

There's no guarantee that an aarch64 machine can execute armv8a code, and indeed many do not.  I think this should be dropped entirely?  Doesn't have to hold up this PR though.
