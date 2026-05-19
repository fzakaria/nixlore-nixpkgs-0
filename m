From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin-lsp: init at 262.4739.0
Date: Tue, 19 May 2026 20:33:14 +0000
Message-ID: <514623.c4491802388@nixpkgs.nixlore.dev>
In-Reply-To: <514623@nixpkgs.nixlore.dev>
References: <514623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514623#issuecomment-4491802388
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just checked the source code is still there?

According to Benedikt's research we cannot build the binary from source, because not all necessary source code has been published -- JetBrains relies on some closed source bits to build `kotlin-lsp`.

> Also in the url can't something like the wayback machine bring back the version as a backup?

I'm not sure whether that is a reliable and accept distribution mechanism.  (Others might know more about this.)

In addition, it seems unlikely that we have a license to use or distribute binaries stored in the Internet Archive if the copyright owner, JetBrains, removes them from their own distribution mechanism, GitHub releases.  (IANAL)
