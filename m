From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus: disable Python 2 bindings
Date: Fri, 03 Jul 2026 22:26:50 +0000
Message-ID: <538185.c4879644624@nixpkgs.nixlore.dev>
In-Reply-To: <538185@nixpkgs.nixlore.dev>
References: <538185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538185#issuecomment-4879644624
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this for now. The original motivation was a local workaround, but that was the wrong layer: applying an ibus override globally invalidated large cached dependency subgraphs, including QtWebEngine and QEMU. We removed the local overlay instead.

This change may still be valid upstream, but it is a mass rebuild and should be re-opened/resent against staging only if there is a concrete Hydra/build failure worth fixing there.
