From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/akkoma: change type of extraStatic sources to types.pathInStore
Date: Sun, 14 Dec 2025 14:04:42 +0000
Message-ID: <470736.c3651110272@nixpkgs.nixlore.dev>
In-Reply-To: <470736@nixpkgs.nixlore.dev>
References: <470736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470736#issuecomment-3651110272
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That’s a great idea!

I suggest however to prefer `types.pathInStore` instead to prevent use of paths outside the store.
