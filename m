From: "JonathanReeve" <JonathanReeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/i18n: Can't set default locale
Date: Wed, 24 Sep 2025 17:20:03 +0000
Message-ID: <445666.c3329940222@nixpkgs.nixlore.dev>
In-Reply-To: <445666@nixpkgs.nixlore.dev>
References: <445666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445666#issuecomment-3329940222
X-GitHub-Login: JonathanReeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eclairevoyant , that works so long as you don't have `console.useXkbConfig = true;` but that's a problem for me, since I  enter my disk encryption login password at boot time and need it to have the same keymap. I've added lots of different configurations, and the ways they all fail, in the Additional Context above. 

@doronbehar , I think it was your PR #356477 that introduces `extraLocales` and deprecates `supportedLocales`? That seems like a regression, IMO, since now I can't set my default locale to `eo` and have the console keymap work, without getting that error about deprecated `supportedLocales`.
