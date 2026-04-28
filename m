From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] plover: fix crashes, move to `python3Packages`, and expose under pkgs/by-name
Date: Tue, 28 Apr 2026 14:24:02 +0000
Message-ID: <512484.c4336123598@nixpkgs.nixlore.dev>
In-Reply-To: <512484@nixpkgs.nixlore.dev>
References: <512484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512484#issuecomment-4336123598
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interesting. Plover 5 should have detected that and used it. Can you test plover 5 specifically?

PR opensteno/plover#1711 indicates that Plover somehow requires the presence of an input method framerork (IBus or Fcitx5) on Wayland to work.
Still, I cannot see how Plover integrates with Fcitx5 from an end user's perspective, as it still requires me to manually switch the Fcitx 5 input method to QWERTY for Plover to produce the correct letters.
