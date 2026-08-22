From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helion: init at 1.1.0.0
Date: Sat, 22 Aug 2026 16:47:27 +0000
Message-ID: <554503.c5381502190@nixpkgs.nixlore.dev>
In-Reply-To: <554503@nixpkgs.nixlore.dev>
References: <554503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554503#issuecomment-5381502190
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review!

> I just have one interrogation, it's not obvious to me what `(lib.getLib stdenv.cc.cc)` and `udev` are needed for, are they needed for some of the nuget deps?

I threw everything and the kitchen sink at it... turns out most of it's not needed. Cleared them out one-by-one and it still seems functional, unless there's a use-case or feature I'm missing.
