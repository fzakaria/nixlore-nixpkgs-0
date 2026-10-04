From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nordvpn: add meshnet support
Date: Sun, 04 Oct 2026 05:19:03 +0000
Message-ID: <564752.rc4176253155@nixpkgs.nixlore.dev>
In-Reply-To: <564752.rc4175182796@nixpkgs.nixlore.dev>
References: <564752@nixpkgs.nixlore.dev> <564752.rc4175182796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564752#discussion_r4176253155
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/hosts-readonly.patch b/pkgs/by-name/no/nordvpn/hosts-readonly.patch

more info:
Turns out different-error already tried this exact flag upstream before. got reply in his email — NordSecurity rejected it for UX reasons (breaks hostname-based peer resolution, e.g. ping <peer>) and explicitly said they won't add it. So this stays as a local patch in nixpkgs; opened #1835 anyway for the record, but I don't expect it to land.
