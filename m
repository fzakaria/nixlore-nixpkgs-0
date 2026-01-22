From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "wireplumber: 0.5.12 -> 0.5.13"
Date: Thu, 22 Jan 2026 19:36:57 +0000
Message-ID: <482761.c3786327851@nixpkgs.nixlore.dev>
In-Reply-To: <482761@nixpkgs.nixlore.dev>
References: <482761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482761#issuecomment-3786327851
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would prefer picking the GNOME patch.

As far as I am aware, gvc's source is included in every project that depends on it, so it would require patching every GNOME package that depends on gvc. So gnome-shell, gnome-control-center, ... ~~But if you can get me a list of packages that depend on gvc, I wouldn't mind opening PRs to patch all of them.~~

Another option that wasn't mentioned previously is to also package wireplumber 0.5.12 as `wireplumber_0_5_12` and, if gnome-shell is enabled, use that as the package for wireplumber. I'm not sure if they're interchangeable, though, so this could cause other problems.

Reverting does sound like the best option here, even with its downsides. 

EDIT: gvc has all of the GNOME projects that depend on it in their README. I'll start working on the PRs.
