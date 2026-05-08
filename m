From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] enpass: Updater fix.
Date: Fri, 08 May 2026 20:07:30 +0000
Message-ID: <508183.c4409486595@nixpkgs.nixlore.dev>
In-Reply-To: <508183@nixpkgs.nixlore.dev>
References: <508183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508183#issuecomment-4409486595
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How did you test this? I'm having trouble with even building the updater:
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
variable $src or $srcs should point to the source
```
