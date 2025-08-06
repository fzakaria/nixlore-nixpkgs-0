From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cosmic: random moments where screen gets locked
Date: Wed, 06 Aug 2025 12:16:13 +0000
Message-ID: <430719.c3159924053@nixpkgs.nixlore.dev>
In-Reply-To: <430719@nixpkgs.nixlore.dev>
References: <430719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430719#issuecomment-3159924053
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think this is a `cosmic-greeter`/`greetd` bug; this sound like `cosmic-comp` itself crashing, which would bring you back to the greeter. Can you check your `cosmic-comp` logs?
>
> ```
> journalctl -xeu session-<some number, use tab completion and see if you can find anything that looks like a crash>.scope
> ```
https://github.com/user-attachments/assets/7f2466f8-1e0c-4490-a903-970331f4a648

I can only see cosmic-session binaries and if I choose one of them. I'm getting "no entries".
