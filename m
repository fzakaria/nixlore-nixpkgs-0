From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: automatically add testVersion where possible
Date: Mon, 30 Jan 2023 22:22:38 +0000
Message-ID: <144503.c1409445446@nixpkgs.nixlore.dev>
In-Reply-To: <144503@nixpkgs.nixlore.dev>
References: <144503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144503#issuecomment-1409445446
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't this be done inside stdenv.mkDerivation ? so other stdenv also get this feature and it avoid boilerplate.
