From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/power-management: only create systemd units when used
Date: Tue, 10 Mar 2026 17:24:53 +0000
Message-ID: <498320.c4033170872@nixpkgs.nixlore.dev>
In-Reply-To: <498320@nixpkgs.nixlore.dev>
References: <498320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498320#issuecomment-4033170872
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've filed https://github.com/NixOS/nixpkgs/pull/498592 as an alternative that restores the previous behavior (before https://github.com/NixOS/nixpkgs/pull/447426) by ensuring that scripts are always non-empty. I'd prefer to find some way to remove unused units, but it seems like this might be more trouble than it's worth.

I've converted this PR back to a draft for now.
