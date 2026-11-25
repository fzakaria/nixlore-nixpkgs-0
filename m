From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus-broker: backport musl build fix
Date: Wed, 25 Nov 2026 12:41:47 +0000
Message-ID: <592985.c7162728703@nixpkgs.nixlore.dev>
In-Reply-To: <592985@nixpkgs.nixlore.dev>
References: <592985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592985#issuecomment-7162728703
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you can drop the musl condition and just always apply the patch, that will make sure that we remove it on the next release.
