From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] node-packages: add nodejs.npm to buildInputs
Date: Mon, 09 Mar 2026 18:03:31 +0000
Message-ID: <498077.c4025735779@nixpkgs.nixlore.dev>
In-Reply-To: <498077@nixpkgs.nixlore.dev>
References: <498077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498077#issuecomment-4025735779
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI: The entire `nodePackages` set is probably going to be dropped very soon

I think we should ensure that the related packages can still be built before completely removing `nodePackages`. For me, the `node2nix` build failure causes my system build to fail.
