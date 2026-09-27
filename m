From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockpit: 367 -> 368
Date: Sun, 27 Sep 2026 11:54:51 +0000
Message-ID: <567437.c5855595890@nixpkgs.nixlore.dev>
In-Reply-To: <567437@nixpkgs.nixlore.dev>
References: <567437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567437#issuecomment-5855595890
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok @alexandru0-dev I made backports of all the cockpit packages, 3 of the 4 had vulns but I think it's better to keep them in sync since one cockpit-machines update needed to be in sync with cockpit due to internal API changes and I don't want them getting out of sync again.

Hmm what do you think about, from here on outwards, just generally backporting all cockpit updates? Maybe not even manually but with automatic backports (which breaks if you skip an update)?

https://github.com/NixOS/nixpkgs/pull/567445
https://github.com/NixOS/nixpkgs/pull/567450
https://github.com/NixOS/nixpkgs/pull/567452
https://github.com/NixOS/nixpkgs/pull/567456
