From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prowler: add updateScript
Date: Mon, 30 Mar 2026 14:23:28 +0000
Message-ID: <504995.r4030989987@nixpkgs.nixlore.dev>
In-Reply-To: <504995@nixpkgs.nixlore.dev>
References: <504995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504995#pullrequestreview-4030989987
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM!

FYI: r-ryantm can actually update packages even without `passthru.updateScript`. But having `passthru.updateScript` gives r-ryantm an alternative way to use `nix-update` instead of its built-in update mechanism.

Reviewed-by: MiniHarinn <MiniHarinn@users.noreply.github.com>
