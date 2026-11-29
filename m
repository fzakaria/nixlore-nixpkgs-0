From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/blocky: add `CacheDirectory` to service config
Date: Sun, 29 Nov 2026 13:17:46 +0000
Message-ID: <594897.c7256432323@nixpkgs.nixlore.dev>
In-Reply-To: <594897@nixpkgs.nixlore.dev>
References: <594897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594897#issuecomment-7256432323
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great idea, could you place cacheDirectory somewhere around runtimeDirectory? It seems strange to place it between the capability sets.

Also on another note, @paepckehh why did you add stateDirectory in https://github.com/Nixos/nixpkgs/commit/00a39d3964625e18d1c36995c383f0648f314305? As far as i know blocky doesn't use the state directory for anything (i couldn't find anything in the config that could use it).
