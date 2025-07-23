From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnupg: Various improvements
Date: Wed, 23 Jul 2025 15:50:04 +0000
Message-ID: <427581.c3109201360@nixpkgs.nixlore.dev>
In-Reply-To: <427581@nixpkgs.nixlore.dev>
References: <427581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427581#issuecomment-3109201360
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron I think this was merged a bit too quickly.

Even though there were no particular showstoppers here it might be worth expanding the comment about FreePG to include that this is a cooperation between several GnuPG distro maintainers.

Also, I think (edit: the suggestion to) change to default keyserver to match upstream needs to be considered carefully as keyserver.ubuntu.com doesn’t have a way of deleting keys short of a GDPR request. This can expose our users to some privacy risk if they send their keys to the default keyserver expecting it to be openpgp.org.
