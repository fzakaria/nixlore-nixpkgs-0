From: "nacno-toporiame" <nacno-toporiame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: iwd with eduroam using EAP-TLS - tracking
Date: Wed, 04 Nov 2026 16:32:09 +0000
Message-ID: <583203.c6636095230@nixpkgs.nixlore.dev>
In-Reply-To: <583203@nixpkgs.nixlore.dev>
References: <583203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583203#issuecomment-6636095230
X-GitHub-Login: nacno-toporiame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps the issue caused by the deprecation [0] of AF_ALG also deserves a documentation, even though [1] claims that AF_ALG would only eventually be removed after the dependency from iwd, bluez and cryptsetup are cleared up.

[0]: https://www.kernel.org/doc/html/v7.3/crypto/userspace-if.html
[1]: https://lore.kernel.org/linux-crypto/04fbbc8611699e469f44edbccdf3cf1ac65075d3.camel@scientia.org/
