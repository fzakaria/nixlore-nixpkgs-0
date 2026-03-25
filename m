From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/veilid: rename 'node_id' and remove old defaults
Date: Wed, 25 Mar 2026 08:55:44 +0000
Message-ID: <445600.c4124846493@nixpkgs.nixlore.dev>
In-Reply-To: <445600@nixpkgs.nixlore.dev>
References: <445600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445600#issuecomment-4124846493
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the PR.

So `node_id` only changed to `public_keys`. I didn't add a `lib.mkRenamedOptionModule` since it seems it doesn't work with submodules #96006

`bootstrap` still exists but the default value was wrong. I think omitting it from the config will make veilid-server use the default.
