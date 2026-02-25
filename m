From: "bertbesser" <bertbesser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/keyd: command(chvt 2) doesn't work
Date: Wed, 25 Feb 2026 21:26:20 +0000
Message-ID: <479962.c3962189066@nixpkgs.nixlore.dev>
In-Reply-To: <479962@nixpkgs.nixlore.dev>
References: <479962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479962#issuecomment-3962189066
X-GitHub-Login: bertbesser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For completeness, the command in question is:
```
[ids]
k:1915:1028:95ac621f

[main]
space=command(echo hi > /tmp/hi)
```
