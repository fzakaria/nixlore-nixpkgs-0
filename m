From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.pantheon-agent-polkit: 8.0.2 -> 8.1.0
Date: Thu, 06 Aug 2026 16:05:19 +0000
Message-ID: <549901.c5207272334@nixpkgs.nixlore.dev>
In-Reply-To: <549901@nixpkgs.nixlore.dev>
References: <549901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549901#issuecomment-5207272334
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is my attempt of this bump: https://github.com/bobby285271/nixpkgs/commit/a0803471a175719b9cb049d40804e3557568d188



https://github.com/elementary/pantheon-agent-polkit/commit/286539c75b12715a9a8301f340762d36d65dcf09 affects this `nixosTests.pantheon` subtest and requires module change:

https://github.com/NixOS/nixpkgs/blob/b5a1961b9c902670dc7fb9beced49f2e64ace761/nixos/tests/pantheon.nix#L87

Btw I think upstream's `systemduserunitdir` default looks correct to me this time, so I didn't override it...
