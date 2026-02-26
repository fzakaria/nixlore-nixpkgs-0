From: "rharish101" <rharish101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: Connection to the local host terminated.
Date: Thu, 26 Feb 2026 21:27:06 +0000
Message-ID: <493934.c3969328603@nixpkgs.nixlore.dev>
In-Reply-To: <493934@nixpkgs.nixlore.dev>
References: <493934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493934#issuecomment-3969328603
X-GitHub-Login: rharish101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah but that's not what OP said. They said just run `machinectl shell` (connecting to the local machine). Does that also not work for you?

Nope, I see the exact same thing:
```
$ sudo machinectl shell caddy-wg-client
[sudo] password for rharish:
Connected to machine caddy-wg-client. Press ^] three times within 1s to exit session.

Connection to machine caddy-wg-client terminated.
```
