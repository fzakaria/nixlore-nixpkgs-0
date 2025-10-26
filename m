From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: add shebang fixup hook
Date: Sun, 26 Oct 2025 16:54:34 +0000
Message-ID: <449340.c3448693329@nixpkgs.nixlore.dev>
In-Reply-To: <449340@nixpkgs.nixlore.dev>
References: <449340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449340#issuecomment-3448693329
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The solution I would favor is to take this patch [pypa/installer#258](https://github.com/pypa/installer/pull/258) so that the interpreter for installed scripts can be customized and then modifying pypaInstallHook to pass the hostPlatform python with the flag.

Then we'd have to keep around a patch which was reverted from upstream.

https://github.com/pypa/installer/pull/263

How does the pypa installer get called? Is it something that python packages call specifically? Or is this something we call? If it's something we call then I'm less opposed to pulling in the patch.
