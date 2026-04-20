From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buf: 1.67.0 -> 1.68.2
Date: Mon, 20 Apr 2026 20:36:35 +0000
Message-ID: <511819.r4143316886@nixpkgs.nixlore.dev>
In-Reply-To: <511819@nixpkgs.nixlore.dev>
References: <511819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511819#pullrequestreview-4143316886
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds fine on all four major platforms. LGTM. Thanks for taking care of this.
Failures are mostly just NPM timing out.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 511819`
Commit: `34d2056ff55d49ced8eab21d0d2ba1f2d00bc57d`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- gitbutler
- redisinsight
- voicevox

  :white_check_mark: 34 packages built:

- adw-gtk3
- ags
- bitwarden-desktop
- buf
- cosmic-settings-daemon
- dart-sass
- dart-sass.pubcache
- discourse
- discourseAllPlugins
- feishin
- gitlab
- gitlab-ee
- homer
- hyprpanel
- ignite-cli
- jekyll
- jsonnet
- jsonnet.doc
- mealie
- mealie.dist
- nixpkgs-manual
- peertube
- peertube.cli
- peertube.runner
- quarto
- quartoMinimal
- r2modman
- rstudio-server
- rstudioServerWrapper
- shopware-cli
- tuliprox
- vaultwarden-webvault
- vikunja
- vikunja-desktop

Reviewed-by: Hythera <Hythera@users.noreply.github.com>
