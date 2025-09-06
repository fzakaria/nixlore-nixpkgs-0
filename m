From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-sdk-crypto-nodejs: 0.3.0-beta.1 -> 0.4.0-beta.1, matrix-hookshot: 7.0.0 -> 7.1.0
Date: Sat, 06 Sep 2025 09:10:34 +0000
Message-ID: <440406.r3191896942@nixpkgs.nixlore.dev>
In-Reply-To: <440406@nixpkgs.nixlore.dev>
References: <440406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440406#pullrequestreview-3191896942
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The version of matrix-sdk-crypto-nodejs should also be bumped for this. Nixpkgs is on 0.3.0-beta1, but this now depends (indirectly) on 0.4.0-beta1: https://github.com/element-hq/matrix-bot-sdk/blob/main/package.json#L58
