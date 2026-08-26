From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] COSMIC stable 1.7.0
Date: Wed, 26 Aug 2026 12:15:43 +0000
Message-ID: <556651.c5425115002@nixpkgs.nixlore.dev>
In-Reply-To: <556651@nixpkgs.nixlore.dev>
References: <556651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556651#issuecomment-5425115002
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting the following error:

```
┏━ 1 Errors:
 ⋮
┃        > Running phase: installPhase
┃        > install flags: --set prefix /nix/store/qcxcck78waz98g7nmhs2cizfi53xjdaz-cosmic-app-library-1.7.0 --set cargo-target-dir target/x86_64-unknown-linux-gnu install
┃        > install -Dm0755 target/x86_64-unknown-linux-gnu/release/cosmic-app-library /nix/store/qcxcck78waz98g7nmhs2cizfi53xjdaz-cosmic-app-library-1.7.0/bin/cosmic-app-library
┃        > install -Dm0644 target/xdgen/com.system76.CosmicAppLibrary.desktop /nix/store/qcxcck78waz98g7nmhs2cizfi53xjdaz-cosmic-app-library-1.7.0/share/applications/com.system76.CosmicAppL…
┃        > install: cannot stat 'target/xdgen/com.system76.CosmicAppLibrary.desktop': No such file or directory
┃        > error: recipe `install` failed on line 56 with exit code 1
┃        For full logs, run:
┃          nix log /nix/store/b4whgya4f7al88gxr13ag73rghwikb33-cosmic-app-library-1.7.0.drv
```

for now. Will report with more later.
