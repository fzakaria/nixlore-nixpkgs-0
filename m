From: "Gordon01" <Gordon01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libopenshot: fix build on darwin
Date: Fri, 13 Nov 2026 22:01:27 +0000
Message-ID: <587660.r5898657887@nixpkgs.nixlore.dev>
In-Reply-To: <587660@nixpkgs.nixlore.dev>
References: <587660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587660#pullrequestreview-5898657887
X-GitHub-Login: Gordon01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Can confirm this works, openshot launches but fails to export due to something about icons.
```
QT_PLUGIN_PATH=/nix/store/fdy2hvkj8ak5qxs5igvrk9klvq0zm6sx-qtsvg-6.12.0/lib/qt-6/plugins \
  /nix/store/7b9ln1xqihxll7v7nnvdr2h3124lkk5a-openshot-qt-3.5.1-unstable-2026-07-23/bin/openshot-qt
```
Fixes that. If you think that this is in scope of the PR, might be also worth fixing with a wrapper or else.

https://github.com/user-attachments/assets/655e3a62-a4a7-4660-ac66-543cbb3342dc

Master version fails to build so might be worth mentioning #584347

Reviewed-by: Gordon01 <Gordon01@users.noreply.github.com>
