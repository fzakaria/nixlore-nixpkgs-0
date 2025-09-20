From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name/README: explicitly suggest version specific override interfaces
Date: Sat, 20 Sep 2025 17:46:19 +0000
Message-ID: <444420.c3315135611@nixpkgs.nixlore.dev>
In-Reply-To: <444420@nixpkgs.nixlore.dev>
References: <444420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444420#issuecomment-3315135611
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm comfortable with considering the override interface unstable on `nixos-unstable`, but what about backports to `release-xx.yy`?

Do you mean packages which are updated on master and _then_ backported? I would like to agree that changing the override interface here should constitute a breaking change, but only because of the choice to backport.
