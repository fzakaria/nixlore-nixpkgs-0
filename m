From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: add check for invalid configuration
Date: Wed, 14 Oct 2026 04:09:04 +0000
Message-ID: <546421.r5512917234@nixpkgs.nixlore.dev>
In-Reply-To: <546421@nixpkgs.nixlore.dev>
References: <546421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546421#pullrequestreview-5512917234
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks good, just two things shellcheck found (sorry for not noticing them earlier).

Also, `-noout` is used instead of `--noout`, which seems to work but is documented nowhere (?).
Maybe switch to using `--noout`.
