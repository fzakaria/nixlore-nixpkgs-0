From: "usovalx" <usovalx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hddtemp: fix start script to work with strictShellChecks enabled
Date: Wed, 23 Sep 2026 00:52:30 +0000
Message-ID: <469112.c5787090130@nixpkgs.nixlore.dev>
In-Reply-To: <469112@nixpkgs.nixlore.dev>
References: <469112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469112#issuecomment-5787090130
X-GitHub-Login: usovalx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, sorry for breaking it for you.
So what exact case that stopped working? Something like this - allowing for glob expansion in there?

```
hardware.sensors.hddtemp.drives = [ "/dev/sd*" ];
```
