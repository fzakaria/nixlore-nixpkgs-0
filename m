From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gnome-keyring: keyring sometimes fails to unlock after login
Date: Sat, 15 Aug 2026 13:58:42 +0000
Message-ID: <504370.c5302557159@nixpkgs.nixlore.dev>
In-Reply-To: <504370@nixpkgs.nixlore.dev>
References: <504370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504370#issuecomment-5302557159
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am using LUKS. You're saying that if I add a password to my login keyring it will be unlocked by LUKS somehow?

What I was trying to say is, that LUKS pass works right away... i.e. keyring (both modal and accessing through system) can be unlocked with the luks pass instead of the user pass, no need to modify anything.
It doesn't solve the problem as the keyring doesn't get unlocked automatically, but it is a workaround (and a hint of what might be going on...)
