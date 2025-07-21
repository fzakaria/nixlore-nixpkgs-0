From: "rdbeni0" <rdbeni0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt: virbr0 always DOWN
Date: Mon, 21 Jul 2025 18:58:41 +0000
Message-ID: <425874.c3098011552@nixpkgs.nixlore.dev>
In-Reply-To: <425874@nixpkgs.nixlore.dev>
References: <425874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425874#issuecomment-3098011552
X-GitHub-Login: rdbeni0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same error (and my network stopped working in libvirt altogether), but adding this line fixed everything:

`networking.firewall.trustedInterfaces = [ "virbr0" ];`
