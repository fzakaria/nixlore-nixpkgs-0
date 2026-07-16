From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub2: 2.12 -> 2.14
Date: Thu, 16 Jul 2026 14:29:41 +0000
Message-ID: <481112.c4993072920@nixpkgs.nixlore.dev>
In-Reply-To: <481112@nixpkgs.nixlore.dev>
References: <481112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481112#issuecomment-4993072920
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hustlerone, nice, I'm glad to see this update, and how many patches it allows us to remove. :o I've left a few comments just asking for more clarification on things.

@hehongbo, thank you for the testing. I've raised a PR to add some more tests https://github.com/NixOS/nixpkgs/pull/542581. If you want to add a test for your xfs issue to nixos/tests/installer.nix, that'd be great!

Ideally we'd merge this earlier in the release window, before we get close to 2026.11, so I intend to merge this after comments addressed, and after this PR gets tested by https://github.com/NixOS/nixpkgs/pull/542581.
