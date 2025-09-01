From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_kanidm_1.6.4_=E2=86=92_1.7.3?=
Date: Mon, 01 Sep 2025 20:45:45 +0000
Message-ID: <439180.c3243232773@nixpkgs.nixlore.dev>
In-Reply-To: <439180@nixpkgs.nixlore.dev>
References: <439180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439180#issuecomment-3243232773
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd also note that using `pkgs.kanidm` rather than a versioned package, combined with long periods between updates, could expose you to jumping more than one release. This is explicitly not supported upstream. Given that you still have a system on 23.11 (!) this could indeed affect you if you were try and update that system.

> Upgrades are supported from 1 release (minor version) before the current stable release.

https://kanidm.github.io/kanidm/master/support.html
