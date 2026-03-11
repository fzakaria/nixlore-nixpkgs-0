From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/frigate: frigate-libavformat-major-version: line 2: grep: command not found
Date: Wed, 11 Mar 2026 21:22:13 +0000
Message-ID: <499019.c4042295526@nixpkgs.nixlore.dev>
In-Reply-To: <499019@nixpkgs.nixlore.dev>
References: <499019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499019#issuecomment-4042295526
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't `ffmpeg.path` overriden, but I did have

```
systemd.services.frigate.path = with pkgs; lib.mkForce [ ... ];
```

due to legacy reasons. Sorry for the noise!
