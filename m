From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: assetripper: opening files not possible
Date: Sat, 31 Jan 2026 03:40:26 +0000
Message-ID: <484171.c3827367957@nixpkgs.nixlore.dev>
In-Reply-To: <484171@nixpkgs.nixlore.dev>
References: <484171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484171#issuecomment-3827367957
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Damn, i just just the comment about it breaking filepickers, yeah nevermind then. First a PR to patch the software to fix this, and then backport it like that to get around this breaking change. The fix from upstream is not really a proper fix, more like a kinda bad workaround.
