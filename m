From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: `firefox --new-instance` fails
Date: Sun, 13 Sep 2026 20:14:23 +0000
Message-ID: <562909.c5655829909@nixpkgs.nixlore.dev>
In-Reply-To: <562909@nixpkgs.nixlore.dev>
References: <562909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562909#issuecomment-5655829909
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`firefox --new-instance` creates a new instance, which will try to lock your profile. If you already run Firefox, that's expected that it will not allow a new instance to start. You would have to pick a different profile (`firefox --new-instance -P other-profile`) to make it work. I don't know why it worked for you before though. So if I'd just consider the title of the issue, I'd say it "works as designed".

And Ctrl+Shift+N is not supposed to start a new instance (it reuses the same process), so - again - not sure why it's not working for you.

And I couldn't reproduce it on my machine running Firefox from unstable, so it would be hard for me to help here. Maybe Martin will have better luck to reproduce it.
