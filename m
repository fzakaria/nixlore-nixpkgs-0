From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fprintd: CVE-2024-37408 auth hijacking
Date: Thu, 18 Jun 2026 00:59:39 +0000
Message-ID: <442117.c4736864059@nixpkgs.nixlore.dev>
In-Reply-To: <442117@nixpkgs.nixlore.dev>
References: <442117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442117#issuecomment-4736864059
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Took a whack at the arch mitigation though haven't tested it yet: [joshperry@e256ef2](https://github.com/joshperry/nixpkgs/commit/e256ef2283759082941ddb6dd422b7d885378db4)

This unfortunately doesn't work as a mitigation, as discussed on the [Arch Wiki](https://wiki.archlinux.org/title/Talk:Fprint).

> What is the current state of this issue?

No mitigation, NixOS is vulnerable.
There should really be an option to disable fprint-based auth for applications that don't grab attention (ie. login managers are fine, but sudo, su, etc. are not).
