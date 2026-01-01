From: "JManch" <JManch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tlp-pd: init at 1.9.0
Date: Thu, 01 Jan 2026 15:31:49 +0000
Message-ID: <475894.c3703829108@nixpkgs.nixlore.dev>
In-Reply-To: <475894@nixpkgs.nixlore.dev>
References: <475894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475894#issuecomment-3703829108
X-GitHub-Login: JManch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changing the power profile with `sudo tlp <profile>` will not update the power profile over dbus because the tlp package is missing the gdbus dep.

https://github.com/linrunner/TLP/blob/303f3e187ff52be3332fed58b096cc5f9e71d4de/tlp-func-base.in#L1327
