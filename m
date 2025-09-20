From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name/README: explicitly suggest version specific override interfaces
Date: Sat, 20 Sep 2025 17:24:35 +0000
Message-ID: <444420.c3315122334@nixpkgs.nixlore.dev>
In-Reply-To: <444420@nixpkgs.nixlore.dev>
References: <444420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444420#issuecomment-3315122334
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm comfortable with considering the override interface unstable on `nixos-unstable`, but what about backports to `release-xx.yy`? I think before we go ahead with this, that we should at least consider if we should update our backport criteria or consider codefying something of a opt-in stable subset of the override interface like https://github.com/NixOS/nixpkgs/pull/444420#issuecomment-3315091817 proposes
