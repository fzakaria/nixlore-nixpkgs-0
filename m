From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: support dynamic modules
Date: Wed, 02 Sep 2026 17:35:52 +0000
Message-ID: <537190.r5092955715@nixpkgs.nixlore.dev>
In-Reply-To: <537190@nixpkgs.nixlore.dev>
References: <537190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537190#pullrequestreview-5092955715
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> The build pins the modules directory to the
absolute path $out/modules, so the objects land in the same place for
every nginx variant built from generic.nix regardless of its
installation prefix. openresty installs nginx under $out/nginx

As I've said in the comments, this doesn't give any value, doing that is standard nixpkgs practice, so it also doesn't need to be in the commit message.
