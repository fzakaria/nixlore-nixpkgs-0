From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noctalia-shell: 4.5.0 -> 4.6.7, noctalia-qs: init at 0.0.9
Date: Mon, 02 Mar 2026 13:22:33 +0000
Message-ID: <495434.r3876183632@nixpkgs.nixlore.dev>
In-Reply-To: <495434@nixpkgs.nixlore.dev>
References: <495434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495434#pullrequestreview-3876183632
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, I just have two questions.

https://github.com/NixOS/nixpkgs/pull/483139 was recently merged for `quickshell` to prevent some unnecessary reloads, should we also patch `noctalia-qs`?

Is the removal of `breakpad` for crash reporting done on purpose? I see that the noctalia's fork still uses it https://github.com/noctalia-dev/noctalia-qs/blob/master/default.nix#L13.
