From: "RSWilli" <RSWilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: COSMIC desktop launches VSCode without new privileges
Date: Mon, 13 Apr 2026 15:20:19 +0000
Message-ID: <509500.c4237533911@nixpkgs.nixlore.dev>
In-Reply-To: <509500@nixpkgs.nixlore.dev>
References: <509500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509500#issuecomment-4237533911
X-GitHub-Login: RSWilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > the integrated terminal is not allowed to call sudo.
> 
> What exactly does this mean?

When using the integrated terminal emulator inside vscode I cannot call sudo from it.

Essentially this: https://discourse.nixos.org/t/sudo-does-not-work-from-within-vscode-fhs/14227

Although I'm not using vscode-fhs, but instead vscode. After I migrated from GNOME to COSMIC I had these issues.
