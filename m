From: "thetayloredman" <thetayloredman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomuks: 0.3.1 -> 26.08
Date: Wed, 09 Sep 2026 16:23:15 +0000
Message-ID: <556173.c5605166976@nixpkgs.nixlore.dev>
In-Reply-To: <556173@nixpkgs.nixlore.dev>
References: <556173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556173#issuecomment-5605166976
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> isn't gomuks the terminal client specifically though?

gomuks is typically used to refer to the legacy client, while gomuks (web/terminal/desktop/android) is used for the more modern one.

to my understanding the other repo packages for gomuks also follow this pattern

I believe the best choice here would be to add a new package gomuks-terminal, following a similar pattern to how we did gomuks web (inherits directly from the gomuks web src). so that legacy gomuks can be later dropped
