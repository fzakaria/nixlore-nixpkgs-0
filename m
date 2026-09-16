From: "ilovelinux" <ilovelinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Bug] Suspend broken on ThinkPad X13 Gen 4, Type 21EX-009FGE
Date: Wed, 16 Sep 2026 15:07:21 +0000
Message-ID: <563903.c5699726768@nixpkgs.nixlore.dev>
In-Reply-To: <563903@nixpkgs.nixlore.dev>
References: <563903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563903#issuecomment-5699726768
X-GitHub-Login: ilovelinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! A few questions to ease triage:
 
- Is this issue related to a Nix package? Which one?
- May this issue be related to the Linux Kernel?
  - You said you tried the latest mainline but it's **still** broken. Is it a recent behavior? Can you bisect the version that introduced it?
- You have an Iris Xe Graphics card but you listed both available drivers. Which one are you using?
- May this issue be caused by your configuration? Could you share it?
- May https://github.com/NixOS/nixos-hardware/ be a better place for this issue?
  - I see https://github.com/NixOS/nixos-hardware/tree/master/lenovo/thinkpad/x13/intel exists but it doesn't have anything related to the issue.

Also, I've found a relevant similar issue:
- https://bbs.archlinux.org/viewtopic.php?id=234913
