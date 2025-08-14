From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cosmic: random moments where screen gets locked
Date: Thu, 14 Aug 2025 16:51:14 +0000
Message-ID: <430719.c3189169151@nixpkgs.nixlore.dev>
In-Reply-To: <430719@nixpkgs.nixlore.dev>
References: <430719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430719#issuecomment-3189169151
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think this is a `cosmic-greeter`/`greetd` bug; this sound like `cosmic-comp` itself crashing, which would bring you back to the greeter. Can you check your `cosmic-comp` logs?
>
> ```
> journalctl -xeu session-<some number, use tab completion and see if you can find anything that looks like a crash>.scope
> ```
~~oh god damn it. I forgot the `sudo` in the beginning.~~

Ok that's interesting. My auto completion doesn't show any `session-1.scope` but if i do `journalctl -xeu session-1.scope` then I do get some log entries. Weird. Is it because I'm using `fish` as my default shell?
