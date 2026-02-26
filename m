From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: Connection to the local host terminated.
Date: Thu, 26 Feb 2026 23:00:21 +0000
Message-ID: <493934.c3969736224@nixpkgs.nixlore.dev>
In-Reply-To: <493934@nixpkgs.nixlore.dev>
References: <493934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493934#issuecomment-3969736224
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was wondering why this isn't caught by this test:

https://github.com/NixOS/nixpkgs/blob/52e3d319c552476ecac87dddb99e0899b8ed6d8f/nixos/tests/systemd-machinectl.nix#L163

But seems that even though we get

```
Connection to the local host terminated.
```

`machinectl` exits with exit code 0 lol


> Note that machinectl shell does not propagate the exit code/status of the invoked shell process. Use
> systemd-run instead if that information is required (see below).
