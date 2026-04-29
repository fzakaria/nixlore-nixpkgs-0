From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] plover: fix crashes, move to `python3Packages`, and expose under pkgs/by-name
Date: Wed, 29 Apr 2026 14:35:40 +0000
Message-ID: <512484.c4344718338@nixpkgs.nixlore.dev>
In-Reply-To: <512484@nixpkgs.nixlore.dev>
References: <512484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512484#issuecomment-4344718338
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still, I cannot see how Plover integrates with Fcitx5 from an end user's perspective, as it still requires me to manually switch the Fcitx 5 input method to QWERTY for Plover to produce the correct letters.

It uses C-S-u to enter Unicode characters — but I think so long as your input method supports that it should be fine.
