From: "PRESFIL" <PRESFIL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] throne: 1.0.13 -> 1.1.2
Date: Sat, 28 Mar 2026 10:31:26 +0000
Message-ID: <489883.c4147812396@nixpkgs.nixlore.dev>
In-Reply-To: <489883@nixpkgs.nixlore.dev>
References: <489883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489883#issuecomment-4147812396
X-GitHub-Login: PRESFIL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I compiled it from the latest commit; throneproj/Throne#1295 seems to have been fixed. But XHTTP + Tuning still doesn't work...

Also noticed, than `polkit` prompt appears only on unsetting checkbox, may be the `polkit` popup patch doesn't work for setting checkbox.

Then I tested TUN mode with `programs.throne.tunMode.setuid = true` and Hysteria host, it worked on latest commit, with fix of throneproj/Throne#1295.

At the very least, we need to update the source and fix the polkit bug (if it's on our end). Xray XHTTP TUN is still  unstable, but the XHTTP proxy works...
