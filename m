From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] weblate: 5.17 -> 2026.6.1
Date: Fri, 12 Jun 2026 14:19:47 +0000
Message-ID: <520436.r4486420467@nixpkgs.nixlore.dev>
In-Reply-To: <520436@nixpkgs.nixlore.dev>
References: <520436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520436#pullrequestreview-4486420467
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nextbox builds fine with #531004 cherry-picked on top of the changes. Builds and runs fine on `x86_64-linux` and `aarch64-linux`. Overall LGTM.

---

https://github.com/NixOS/nixpkgs/blob/04f06dbb81194e06a97ef345eb62c7633c50a43c/pkgs/development/python-modules/weblate-schemas/default.nix#L28-L33

Has been updated [upstream](https://github.com/WeblateOrg/weblate_schemas/blob/4972d2415e03a28b63144bcab13f1b4b4c826b96/pyproject.toml#L24-L25). Most of them don't seem necessary anymore.
