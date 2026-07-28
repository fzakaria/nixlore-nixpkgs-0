From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] various: remove gtk2 support where it is off by default
Date: Tue, 28 Jul 2026 20:57:40 +0000
Message-ID: <544746.c5109598396@nixpkgs.nixlore.dev>
In-Reply-To: <544746@nixpkgs.nixlore.dev>
References: <544746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544746#issuecomment-5109598396
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With `lxpanel` and `pcmanfm` dropping GTK2 support, we can also remove `libfm`'s GTK2 support, this likely also resolves `jgmenu`.

There are several things that defaulted to GTK 2 but supported GTK 3 that I intentionally left out of this PR (wanted this to be simple with no functional changes); I figure we can do those separately.
