From: "hey2022" <hey2022@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ankiAddons.anki-contanki: init at 1.0
Date: Sun, 12 Apr 2026 18:03:29 +0000
Message-ID: <507286.c4232200894@nixpkgs.nixlore.dev>
In-Reply-To: <507286@nixpkgs.nixlore.dev>
References: <507286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507286#issuecomment-4232200894
X-GitHub-Login: hey2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm glad you wen through the effort to make this PR and hope the experience you've gained will make it much easier to do similar work in the future. If you're ever stuck on something, I'm happy to help.

This has indeed been a big learning experience for me. I haven't written any Anki addons before learning how to package them, but now I feel that I've read enough source code to be able to write a simple addon of my own. After gaining this experience, it is easier to identify where to patch, and in hindsight, the resulting patch may be pretty simple. However, I feel that most new contributors were like me and don't have that experience. When first starting to package an addon, the never-ending errors are really demotivating in a codebase you don't really understand. It feels like randomly changing lines and praying that it will work. I even stopped using my Anki controller for a good half year because I tried to package it before, but eventually gave up, so this is actually my second go at packaging Contanki after learning more about addons.

What I want to say is that I don't currently like how steep the learning curve is for packaging addons and wish for that to change. I respect your decision to be careful with the Anki support, and being much more experienced, I trust your judgment. Your support so far has been greatly helpful in this journey, and I'll probably ask for a lot more help. I hope in the future we can figure out a better solution to these problems and make packaging addons much less of a pain.

I will make changes to this pr to only patch Contanki compared to patching the builtin functionality. I'm currently in exam season, so sorry if it takes a while.
