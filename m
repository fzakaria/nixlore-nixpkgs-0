From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qwen-code: 0.0.6 -> 0.0.11
Date: Sat, 13 Sep 2025 19:09:43 +0000
Message-ID: <442446.c3288744791@nixpkgs.nixlore.dev>
In-Reply-To: <442446@nixpkgs.nixlore.dev>
References: <442446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442446#issuecomment-3288744791
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't replicate the error locally and I don't understand why `jq` input added to `nativeBuildInputs` isn't available during `postPatch`. Also ofBorg seems to build the package successfully, at least on Linux
