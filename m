From: "blokyk" <blokyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bellepoule: 5.5 -> 5.7
Date: Mon, 22 Jun 2026 23:00:29 +0000
Message-ID: <534294.c4773919734@nixpkgs.nixlore.dev>
In-Reply-To: <534294@nixpkgs.nixlore.dev>
References: <534294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534294#issuecomment-4773919734
X-GitHub-Login: blokyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i will note (though this isn't blocking or anything) that this didn't have any automatic update for 5.6 from r-ryantm, and it doesn't have [a `passthru.updateScript`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates), but it could be useful to have auto-updates. yes, it wouldn't have helped in _this_ specific case, since upstream didn't tag 5.7, but it could otherwise be pretty useful in the future.
