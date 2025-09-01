From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_kanidm_1.6.4_=E2=86=92_1.7.3?=
Date: Mon, 01 Sep 2025 15:25:19 +0000
Message-ID: <439180.c3242736523@nixpkgs.nixlore.dev>
In-Reply-To: <439180@nixpkgs.nixlore.dev>
References: <439180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439180#issuecomment-3242736523
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, and you can already use kanidm 1.7 by the recommended `services.kanidm.package = pkgs.kanidm_1_7;`

I'm aware of that and will probably do that next; but on the other hand, this means that I now have a configuration that needs to be updated every three months even though there are no notable changes.

> You don't need to wait for the default version to be updated. In fact, for newer installs we recommend you always pin to a version: 

Interestingly, the only machine where I didn't set the version explicitly is too old (23.11) to be affected by this, so it falls back to `pkgs.kanidm`.

> I'm specifically responding to the initial request which is for Unstable

All my machines are on `unstable` or `unstable-small`. The reason I created this issue was that from reading the linked instructions in the issue, I was under the impression that using `services.kanidm.package = pkgs.kanidm;` which I have on my machines is fine as it follows the supported upstream.
