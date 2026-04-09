From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] electron-{source,bin,chromedriver}: updates
Date: Thu, 09 Apr 2026 16:19:00 +0000
Message-ID: <501579.c4215753918@nixpkgs.nixlore.dev>
In-Reply-To: <501579@nixpkgs.nixlore.dev>
References: <501579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501579#issuecomment-4215753918
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we need to fix some patches...
```
       > applying patch /nix/store/qlgf43p6z2mwhab7w1xkma0nclph9bcz-41-skia-patchdir.patch
       > patching file electron/patches/config.json
       > Hunk #1 FAILED at 12.
       > 1 out of 1 hunk FAILED -- saving rejects to file electron/patches/config.json.rej
       For full logs, run:
           nix log /nix/store/h7kd54ymvxyxvm9jp1vnvs69fhq5k58y-electron-unwrapped-41.2.0.drv
```
