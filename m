From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: "Can't open Firefox because a copy of Firefox is already open" error when running on MacOS Golden Gate Developer Beta 2+
Date: Tue, 30 Jun 2026 04:48:30 +0000
Message-ID: <535123.c4839959401@nixpkgs.nixlore.dev>
In-Reply-To: <535123@nixpkgs.nixlore.dev>
References: <535123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535123#issuecomment-4839959401
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a machine with any beta versions installed, so it may be challenging for me to debug it.

To start, could you please attach a screenshot of the error dialog? Also, when you run the binary inside the .app bundle, does it print anything on tty? If so, could you please share what you see there?

To isolate potential Home Manager integration issues from the derivation problems, if you could test without pre-generated HM profile and see if the app can initialize a new environment without the error you see, that could help to pinpoint the problematic area.

Do you see any fresh crashes / stacktraces in Console.app after this happens?

I assume you run the `firefox` derivation (not -beta / -devedition / -esr / -bin)? Can you reproduce the same error regardless of the flavor of the Firefox build, or only for `firefox`?

Please also share exact nixpkgs git hash you pull the package from.

@lunrox-luna
