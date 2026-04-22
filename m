From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Backport_to_Stable:_mesa_25.2.6_=E2=86=92_25.3.6?=
Date: Wed, 22 Apr 2026 08:19:43 +0000
Message-ID: <512226.c4294650381@nixpkgs.nixlore.dev>
In-Reply-To: <512226@nixpkgs.nixlore.dev>
References: <512226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512226#issuecomment-4294650381
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We generally don't backport Mesa versions, though there have been some suggestions to revisit that policy.

Where would this be discussed? One thing to consider is that [mesa only releases stable releases for the last release](https://docs.mesa3d.org/releasing.html#stable-releases), which means that since around December version 25.2.x is EOL, I guess. In any case we could update to 25.2.8, which is the latest 25.2 release, but I don't know if that contains the bugfixes mentioned.
