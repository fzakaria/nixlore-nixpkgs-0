From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 26.11 Upgrade destroyed my system (GRUB error: symbol grub_memcpy not found)
Date: Fri, 11 Dec 2026 06:53:54 +0000
Message-ID: <597629.c7612667982@nixpkgs.nixlore.dev>
In-Reply-To: <597629@nixpkgs.nixlore.dev>
References: <597629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597629#issuecomment-7612667982
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wonder what can cause this, and why it not a issue every body has.

Since https://github.com/NixOS/nixpkgs/pull/507588 all user services with changed configuration get restarted including the desktop session. This is a fatal flaw. I don't understand why no one catched it in unstable or beta. They might just be used to having an unstable system. It needs to be fixed per desktor or window manager and we have like 40 and there is no coordinated effort to bring them to the same quality standard, so most don't work well. I have tested many desktops and created issues and some issues i created in 2017 are still open, ever security related ones.

@VincentRavera which desktop do you use?
