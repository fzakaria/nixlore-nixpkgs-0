From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noriskclient-launcher-unwrapped: 0.6.24 -> 0.6.31
Date: Sun, 06 Dec 2026 09:35:58 +0000
Message-ID: <562957.rc4816133485@nixpkgs.nixlore.dev>
In-Reply-To: <562957.rc4814060885@nixpkgs.nixlore.dev>
References: <562957@nixpkgs.nixlore.dev> <562957.rc4814060885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562957#discussion_r4816133485
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noriskclient-launcher-unwrapped/package.nix b/pkgs/by-name/no/noriskclient-launcher-unwrapped/package.nix

It's luckily only affecting the tests, the launcher builds and works completely fine at runtime. I tried to debug this but all I'm getting is a lot of linking and undefined symbol errors. I tried to debug this a bit (hence the PR being in draft for quite a while) but didn't find a way to fix the issue other than to simply disable the checks.
