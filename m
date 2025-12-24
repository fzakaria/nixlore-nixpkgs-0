From: "gshpychka" <gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/recyclarr: use 'LoadCredential'
Date: Wed, 24 Dec 2025 07:36:22 +0000
Message-ID: <460309.c3688953469@nixpkgs.nixlore.dev>
In-Reply-To: <460309@nixpkgs.nixlore.dev>
References: <460309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460309#issuecomment-3688953469
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @gshpychka from this broken state, does using `lib.mkBefore` on your secret files then _unbreak_ it?

Sorry, could you provide a snippet for me to try? I couldn't find any documentation for mkBefore so not sure how/where to use it.

If you meant like this:

>         api_key._secret = lib.mkBefore "/run/credentials/recyclarr.service/radarr-api-key";

Then no, it seems to have no practical effect.
