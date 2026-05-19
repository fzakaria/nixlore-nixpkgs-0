From: "c2fc2f" <c2fc2f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: don't restart niri.service on switch
Date: Tue, 19 May 2026 09:06:07 +0000
Message-ID: <519740.c4486164099@nixpkgs.nixlore.dev>
In-Reply-To: <519740@nixpkgs.nixlore.dev>
References: <519740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519740#issuecomment-4486164099
X-GitHub-Login: c2fc2f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For my part, to make it work properly, I had to add this
```nix
systemd.user.services.niri.stopIfChanged = false;
```
