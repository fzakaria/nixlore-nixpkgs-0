From: "frantathefranta" <frantathefranta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrtag: 0.20.0 -> 0.31.0
Date: Thu, 16 Apr 2026 15:40:02 +0000
Message-ID: <510137.c4261373203@nixpkgs.nixlore.dev>
In-Reply-To: <510137@nixpkgs.nixlore.dev>
References: <510137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510137#issuecomment-4261373203
X-GitHub-Login: frantathefranta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> its probably possible to skip the failing test on darwin with `checkFlags`, i don't know the syntax to skip go tests tho

Forgot about that, it used to fail on Linux as well, so when I was building it myself, I just set `doCheck = false`. Not a big fan of that, let me see what I can figure out about this.
