From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: add pciutils to the runtime libraries
Date: Sat, 03 Oct 2026 20:19:06 +0000
Message-ID: <569766.r5402571738@nixpkgs.nixlore.dev>
In-Reply-To: <569766@nixpkgs.nixlore.dev>
References: <569766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569766#pullrequestreview-5402571738
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`strace -ff -o discord/ discord` confirms that multiple processes are trying to load `libpci.so.3` at runtime.

Reviewed-by: Scrumplex <Scrumplex@users.noreply.github.com>
