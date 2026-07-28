From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] various: remove gtk2 support where it is off by default
Date: Tue, 28 Jul 2026 13:56:11 +0000
Message-ID: <544746.c5105070849@nixpkgs.nixlore.dev>
In-Reply-To: <544746@nixpkgs.nixlore.dev>
References: <544746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544746#issuecomment-5105070849
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `lxpanel` and `pcmanfm` dropping GTK2 support, we can also remove `libfm`'s GTK2 support, this likely also resolves `jgmenu`.

`libwnck2` can be dropped later.
