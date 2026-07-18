From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] python3Packages.stanza: 1.13.0 -> 1.14.0
Date: Sat, 18 Jul 2026 17:58:20 +0000
Message-ID: <543274.c5012320707@nixpkgs.nixlore.dev>
In-Reply-To: <543274@nixpkgs.nixlore.dev>
References: <543274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543274#issuecomment-5012320707
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, upstream introduced a breaking change:

> Note: lemmatizer models from v1.13.0 are not compatible with v1.14.0. Please re-download or convert existing models. https://github.com/stanfordnlp/stanza/pull/1627

My understanding of the backport policy is that we need to backport manually:

https://github.com/NixOS/nixpkgs/pull/543283

(but I'd very much like to be wrong here)
