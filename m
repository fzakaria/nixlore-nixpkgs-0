From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtksourceview: Prevents timeout of gtksourceview build when resources are contested
Date: Mon, 12 Oct 2026 20:52:58 +0000
Message-ID: <573199.c6132418610@nixpkgs.nixlore.dev>
In-Reply-To: <573199@nixpkgs.nixlore.dev>
References: <573199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573199#issuecomment-6132418610
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the prefix for you. Technically, the package attributes are `gtksourceview4` and `gtksourceview5` and there is no package `gtksourceview`. Getting the prefix right is good practice [because it influences what OfBorg (CI) builds](https://github.com/NixOS/nixpkgs/blob/cb05a63e8584e596c5747f368669e7c7ff3615aa/pkgs/README.md#commit-conventions). Not super important in this case, but good practice.
