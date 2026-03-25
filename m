From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vikunja, vikunja-desktop: 2.2.0 -> 2.2.2
Date: Wed, 25 Mar 2026 16:58:16 +0000
Message-ID: <503415.r4008312308@nixpkgs.nixlore.dev>
In-Reply-To: <503415@nixpkgs.nixlore.dev>
References: <503415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503415#pullrequestreview-4008312308
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I have a different hash for both `pnpmDeps` and `frontend.pnpmDeps`: (`x86_64-linux`)

```
error: hash mismatch in fixed-output derivation '/nix/store/3shls8y7hfjw398avlmrcyjcgi25isv9-vikunja-frontend-pnpm-deps.drv':
        likely URL: (unknown)
         specified: sha256-+m9wT5bJT47UtR+1rkLb0KbmOVOYTHlawd4oIgYzyYk=
            got:    sha256-6Fq0dxqGNMOhiK3BxflBRREDXHCdvburrm4/0H930zE=
error: 1 dependencies of derivation '/nix/store/5ca70wlfy5v4g826sgbnywzq92ghxrsn-vikunja-frontend-2.2.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ync8bagdzrw4qwpdyr95hli7yl8svk0r-vikunja-2.2.2-go-modules.drv' failed to build
error: 2 dependencies of derivatiDownloading app-builder-bin@5.0.0-alpha.12: 72.51 MB/72.51 MB, donefailed to build

error: hash mismatch in fixed-output derivation '/nix/store/v5yxg77k1bxrli732fdrmjlj3557g64k-vikunja-desktop-2.2.0-pnpm-deps.drv':
        likely URL: (unknown)
         specified: sha256-4+r+1Yi3BS7LHFIY4VOGMhG2RW/KcTy67oqkfXiMW7k=
            got:    sha256-TRjH0pqBIXqd/XxbY5kQS+TGhfX3encs9bB1YeE55Xg=
error: 2 dependencies of derivation '/nix/store/ywv2wxx63k8lqc331qv7k4frwbjcrj48-vikunja-desktop-2.2.0.drv' failed to build
error: 2 dependencies of derivation '/nix/store/17irrgkh6is7l522nhm10nfpi8cdab42-review-shell.drv' failed to build
```
:c We really need to find out the reason for that – I added that to my todo list.
