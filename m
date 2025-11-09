From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/default.nix: Allow specialArgs to be passed
Date: Sun, 09 Nov 2025 12:08:05 +0000
Message-ID: <442886.r3439875445@nixpkgs.nixlore.dev>
In-Reply-To: <442886@nixpkgs.nixlore.dev>
References: <442886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442886#pullrequestreview-3439875445
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

While I'm not keen on encouraging further use of `specialArgs`, this isn't the place to have that debate.

This PR improves consistency across module eval interfaces and retains the relevant caveat from `lib.evalModules`.

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
