From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: postman
Date: Sun, 17 Aug 2025 20:14:11 +0000
Message-ID: <434364.c3194625736@nixpkgs.nixlore.dev>
In-Reply-To: <434364@nixpkgs.nixlore.dev>
References: <434364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434364#issuecomment-3194625736
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That’s my bad for merging without throughly checking the diff… odd it didn’t update though.

r-ryantm only runs on x86_64-linux, the package needs a update script like the one in https://github.com/NixOS/nixpkgs/blob/0a574ca00f15f0032f0d484f4e3479ffc3fa155f/pkgs/by-name/ra/raycast/package.nix#L50

or in one of these

```
$ fd --type f "update.sh" | xargs rg --files-with-matches "darwin"
pkgs/tools/admin/pulumi-bin/update.sh
pkgs/tools/admin/google-cloud-sdk/update.sh
pkgs/development/python-modules/playwright/update.sh
pkgs/development/python-modules/semgrep/update.sh
pkgs/development/compilers/graalvm/community-edition/update.sh
pkgs/by-name/zo/zoom-us/update.sh
pkgs/by-name/wa/waveterm/update.sh
pkgs/by-name/wa/warp-terminal/update.sh
pkgs/tools/admin/ibmcloud-cli/update.sh
pkgs/by-name/tr/trilium-next-desktop/update.sh
pkgs/by-name/ta/tailwindcss_4/update.sh
pkgs/by-name/sy/sysdig-cli-scanner/update.sh
pkgs/by-name/sa/sauce-connect/update.sh
pkgs/development/compilers/purescript/purescript/update.sh
pkgs/by-name/sp/spotify/update.sh
pkgs/by-name/ra/rar/update.sh
pkgs/by-name/ph/phoenixd/update.sh
pkgs/by-name/si/signal-desktop-bin/update.sh
pkgs/by-name/nr/nrfutil/update.sh
pkgs/by-name/ty/typesense/update.sh
pkgs/by-name/up/upsun/update.sh
pkgs/by-name/re/redmine/update.sh
pkgs/by-name/ta/tabnine/update.sh
pkgs/by-name/os/osu-lazer-bin/update.sh
pkgs/by-name/pd/pdfium-binaries/update.sh
pkgs/by-name/sl/slack/update.sh
pkgs/by-name/ng/ngrok/update.sh
pkgs/by-name/lo/localsend/update.sh
pkgs/by-name/pl/platformsh/update.sh
pkgs/by-name/lm/lmstudio/update.sh
pkgs/by-name/kr/krunker/update.sh
pkgs/by-name/ha/hamrs-pro/update.sh
pkgs/by-name/db/dbgate/update.sh
pkgs/by-name/ho/hoppscotch/update.sh
pkgs/by-name/br/brave/update.sh
pkgs/by-name/gh/gh-copilot/update.sh
pkgs/by-name/db/dbeaver-bin/update.sh
pkgs/by-name/_1/_1password-gui/update.sh
pkgs/by-name/gi/gitkraken/update.sh
pkgs/by-name/co/coder/update.sh
pkgs/by-name/bo/boundary/update.sh
pkgs/by-name/co/code-cursor/update.sh
pkgs/by-name/bu/buck2/update.sh
pkgs/by-name/co/codeium/update.sh
pkgs/development/tools/infisical/update.sh
pkgs/by-name/br/breitbandmessung/update.sh
pkgs/by-name/gd/gdevelop/update.sh
pkgs/by-name/ar/archi/update.sh
pkgs/by-name/mi/miru/update.sh
pkgs/by-name/_1/_1password-cli/update.sh
pkgs/applications/office/trilium/update.sh
pkgs/by-name/cl/clouddrive2/update.sh
pkgs/by-name/go/google-chrome/update.sh
pkgs/by-name/co/confluent-cli/update.sh
pkgs/by-name/le/legends-of-equestria/update.sh
pkgs/by-name/qq/qq/update.sh
pkgs/by-name/ta/tailwindcss_3/update.sh
```
