From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mullvad-vpn: {2025.14 -> 2026.1, add jackr, airone01 as maintainers, modernize}
Date: Thu, 30 Apr 2026 15:33:57 +0000
Message-ID: <513943.r4206452601@nixpkgs.nixlore.dev>
In-Reply-To: <513943@nixpkgs.nixlore.dev>
References: <513943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513943#pullrequestreview-4206452601
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Rollback the `versionCheckHook`. #509554 works fine with it. It's something in the refactor that's causing the problem. I'm not entirely sure what, but worst case scenario we can use `testVersion` and `finalPackage`.

Also, please add me as a maintainer as well; I thought I was maintaining this too but apparently it's just `mullvad-browser`.
