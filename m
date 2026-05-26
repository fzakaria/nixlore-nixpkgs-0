From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why would someone disable `security.enableWrappers`?
Date: Tue, 26 May 2026 14:35:32 +0000
Message-ID: <518955.c4545117326@nixpkgs.nixlore.dev>
In-Reply-To: <518955@nixpkgs.nixlore.dev>
References: <518955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518955#issuecomment-4545117326
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not at all exposed to "normal" users.

What do you mean by this? You _can_ find it [here](https://search.nixos.org/options?channel=unstable&query=wrappers&size=15#show=option%253Asecurity.enableWrappers) so I guess it is pretty visible. There is a mechanism to hide options - it is the `visible` argument to `mkOption`.
