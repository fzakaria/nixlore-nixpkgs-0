From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_displaycal:_3.9.16_=E2=86=92_3.9.17?=
Date: Thu, 11 Sep 2025 14:24:44 +0000
Message-ID: <442021.r3211954705@nixpkgs.nixlore.dev>
In-Reply-To: <442021@nixpkgs.nixlore.dev>
References: <442021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442021#pullrequestreview-3211954705
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm [running](https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/17647582592) a nixpkgs-review, but this should be good.

Nitpick: as per the [commit conventions](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions), it'd be _great_ to see changelogs linked in commit message bodies (and PR descriptions). You may find this easier to remember if you also add `meta.changelog` to your package:

```nix
changelog = "https://github.com/eoyilmaz/displaycal-py3/releases/tag/${version}";
```

...which you can then eval with:
```
$ nix-instantiate --eval -A displaycal.meta.changelog
```

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
