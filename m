From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] plover: fix crashes, move to `python3Packages`, and expose under pkgs/by-name
Date: Sun, 26 Apr 2026 15:10:16 +0000
Message-ID: <512484.c4322327755@nixpkgs.nixlore.dev>
In-Reply-To: <512484@nixpkgs.nixlore.dev>
References: <512484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512484#issuecomment-4322327755
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Pandapip1 Could you confirm that both `plover_4` and `plover_5` works?

I just tested the functionality of `plover_4` and `plover_5` on my GNOME tablet, and they both crashed on startup. The very two packages from PR #419593 also doesn't work on my tablet.

If it works on my device, I'll try on my LXQt desktop, where `plover.dev` from Nixpkgs 24.11 used to run.
