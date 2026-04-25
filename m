From: "moiesq" <moiesq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stash: 0.29.1 -> 0.31.1
Date: Sat, 25 Apr 2026 11:21:29 +0000
Message-ID: <511394.c4319492838@nixpkgs.nixlore.dev>
In-Reply-To: <511394@nixpkgs.nixlore.dev>
References: <511394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511394#issuecomment-4319492838
X-GitHub-Login: moiesq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it :) I was trying to make as few modifications as possible to just get it to work, but I think your approach is cleaner.
I am not familiar with nix-update which you use. Does it update all hash values (pnpmHash, gitHash, srcHash, vendorHash) directly in the package.nix file when the update.sh script is run?
