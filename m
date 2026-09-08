From: "fabiangreffrath" <fabiangreffrath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woof-doom: 15.3.0 -> 16.0.0, modernize
Date: Tue, 08 Sep 2026 17:18:17 +0000
Message-ID: <561240.c5589070093@nixpkgs.nixlore.dev>
In-Reply-To: <561240@nixpkgs.nixlore.dev>
References: <561240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561240#issuecomment-5589070093
X-GitHub-Login: fabiangreffrath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Woof doesn't directly link against libflac. It links against libsndfile, though, and uses that to decode whatever music the maps provide. Libsndfile links against libflac, apparently.
