From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-output-monitor: allow overriding generated package more easily
Date: Sat, 22 Aug 2026 13:14:25 +0000
Message-ID: <553339.c5380601820@nixpkgs.nixlore.dev>
In-Reply-To: <553339@nixpkgs.nixlore.dev>
References: <553339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553339#issuecomment-5380601820
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am confused by this.

Isn’t

```nix
pkgs.nix-output-monitor.override { extraComposeFunctions = [ f ] }
```
equivalent to
```
f pkgs.nix-output-monitor
```

I am unsure what this change buys you?
