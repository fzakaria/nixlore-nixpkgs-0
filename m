From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: envoy
Date: Fri, 03 Apr 2026 20:02:58 +0000
Message-ID: <438433.c4185000541@nixpkgs.nixlore.dev>
In-Reply-To: <438433@nixpkgs.nixlore.dev>
References: <438433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438433#issuecomment-4185000541
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, linked PR should address FOD hash drifting, but by removing compression deps output becomes too big for Hydra
```
6.9G	/nix/store/sjcjzgsd20x83v1jrapvwyk3qx361sg7-envoy-1.36.5-deps.tar
```
for `x86_64-linux`

So something needs to be done. Short-term maybe returning compression as opt-in
