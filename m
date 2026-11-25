From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus-broker: backport musl build fix
Date: Wed, 25 Nov 2026 11:27:46 +0000
Message-ID: <592985.c7161078939@nixpkgs.nixlore.dev>
In-Reply-To: <592985@nixpkgs.nixlore.dev>
References: <592985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592985#issuecomment-7161078939
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ❌ 1 package still failing to build (also failed on master):
> * pkgsCross.musl64.dbus-broker

The build chain includes musl sqlite and libapparmor, which currently fails to build properly. This will be fixed by #592996 and #592986.
