From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/recyclarr: use 'LoadCredential'
Date: Sun, 23 Nov 2025 22:41:51 +0000
Message-ID: <460309.c3568418534@nixpkgs.nixlore.dev>
In-Reply-To: <460309@nixpkgs.nixlore.dev>
References: <460309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460309#issuecomment-3568418534
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My point is, your file would still be mounted by the LoadCredential script, using the path you set up.

Could it be an ordering issue in the list or `LoadCredential` files?
