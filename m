From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/polkit: modernize, make pkexec wrapper opt-in
Date: Fri, 12 Jun 2026 02:59:46 +0000
Message-ID: <530106.c4686919862@nixpkgs.nixlore.dev>
In-Reply-To: <530106@nixpkgs.nixlore.dev>
References: <530106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530106#issuecomment-4686919862
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that login in COSMIC was timing out. We have NixOS VM tests that handle session login (via the first-party greeter) and autologin. If in future a similar problem is encountered, I suggest you try to build all 4 `nixosTests.cosmic*` tests and see the logs yourself. Faster than booting into a scratch VM. :)

On that note, did you figure out why the login was timing out?
