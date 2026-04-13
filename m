From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnx: 1.20.1 -> 1.21.0
Date: Mon, 13 Apr 2026 23:49:44 +0000
Message-ID: <504718.c4240336239@nixpkgs.nixlore.dev>
In-Reply-To: <504718@nixpkgs.nixlore.dev>
References: <504718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504718#issuecomment-4240336239
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this make sense to backport because of https://github.com/NixOS/nixpkgs/issues/508657? ~I can make the cherry-pick commit but wanted to check in case folks are about the number of rebuilds.~ 

Edit: I see that this is a new package setup so this can't be easily cherry picked. There have been a good amount of changes since 1.19.0 that will need to get ported. Happy to do that if that seems like the move, but will defer on if that makes sense or not.
