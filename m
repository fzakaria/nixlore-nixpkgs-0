From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: fix pkgsStatic on aarch64-darwin
Date: Wed, 28 Jan 2026 17:21:38 +0000
Message-ID: <484571.c3812705530@nixpkgs.nixlore.dev>
In-Reply-To: <484571@nixpkgs.nixlore.dev>
References: <484571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484571#issuecomment-3812705530
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Haven't noticed any other failures specific to "static cross" yet, but I'll wait for your local fixes until I poke around these parts again.

Mine are not done and I haven't worked on them in a while, so don't wait for them. This was mostly taken out of https://github.com/NixOS/nixpkgs/pull/383165. I don't remember anymore where I hit other things exactly, they have possibly been fixed in the meantime in better ways or so.

If a lot of stuff is building, except for TH due to networking, that is a great sign.
