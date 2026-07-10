From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cosmic: migrate from gnome-keyring to oo7
Date: Fri, 10 Jul 2026 03:31:46 +0000
Message-ID: <539810.c4931717879@nixpkgs.nixlore.dev>
In-Reply-To: <539810@nixpkgs.nixlore.dev>
References: <539810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539810#issuecomment-4931717879
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks @caniko for your testing! I did some tests to and noticed the same issue where the keyring was not unlocked upon login (although I couldn't replicate the electron apps issue). I'm working on this already

Would it be possible for you to add a test for this to `/nixos/tests/cosmic/`?
