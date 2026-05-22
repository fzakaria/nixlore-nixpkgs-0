From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mos: cannot start on login
Date: Fri, 22 May 2026 18:33:16 +0000
Message-ID: <515901.c4521754302@nixpkgs.nixlore.dev>
In-Reply-To: <515901@nixpkgs.nixlore.dev>
References: <515901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515901#issuecomment-4521754302
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. For what it's worth, this has been reported upstream (https://github.com/Caldis/Mos/issues/873), with behaviour matching what you describe. This is more curious, since my setup doesn't differ from the ones reported (M1 Pro Macbook, macOS 26.3.1), yet works just fine... I wonder if logs reveal anything relevant.

That said, workarounds like creating a Shortcut action or launching it via script can hopefully do the job until it gets resolved.
