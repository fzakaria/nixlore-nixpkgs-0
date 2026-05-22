From: "fnune" <fnune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinentry-kwallet: init at 3.03
Date: Fri, 22 May 2026 09:15:08 +0000
Message-ID: <425755.c4517331418@nixpkgs.nixlore.dev>
In-Reply-To: <425755@nixpkgs.nixlore.dev>
References: <425755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425755#issuecomment-4517331418
X-GitHub-Login: fnune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this. The Plasma 6 path is different: `ksecretd` exposes KWallet via the Secret Service API, so `pinentry-qt` can talk to KWallet directly without a dedicated `pinentry-kwallet` binary. The `kwalletcli` dependency was also removed from nixpkgs on 2026-05-14 with the Plasma 5 EOL cleanup, so this wouldn't build on master without rework.

Thanks for the reviews.
