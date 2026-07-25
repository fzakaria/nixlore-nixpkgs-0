From: "kas2020-commits" <kas2020-commits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gdm: UID mismatch of gdm-greeter-* users due to update
Date: Sat, 25 Jul 2026 14:30:34 +0000
Message-ID: <525919.c5078857804@nixpkgs.nixlore.dev>
In-Reply-To: <525919@nixpkgs.nixlore.dev>
References: <525919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525919#issuecomment-5078857804
X-GitHub-Login: kas2020-commits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unsure if this is the same root cause, but I'm running into a new failure mode on 26.11 where gdm auto logs in as user `gdm-greeter`. I don't get the usual user login page.

This might have to do with me using systemd-homed? I'm not sure, but it's very weird and might be related to this.
