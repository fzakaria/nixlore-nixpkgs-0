From: "layzyoldman" <layzyoldman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vesta-viewer: fix crash on File > Save/Export
Date: Sun, 19 Apr 2026 01:21:31 +0000
Message-ID: <511270.c4274922598@nixpkgs.nixlore.dev>
In-Reply-To: <511270@nixpkgs.nixlore.dev>
References: <511270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511270#issuecomment-4274922598
X-GitHub-Login: layzyoldman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the `postInstall` script was not necessary, but the symlink loop is, otherwise I hit errors like
```console
The file (/home/rc/fix-vesta/nixpkgs/result/bin/elements.ini) was not opened.
```
