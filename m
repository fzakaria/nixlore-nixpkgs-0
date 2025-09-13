From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm_10: 10.15.1 -> 10.17.0
Date: Sat, 13 Sep 2025 10:40:13 +0000
Message-ID: <442505.c3288074364@nixpkgs.nixlore.dev>
In-Reply-To: <442505@nixpkgs.nixlore.dev>
References: <442505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442505#issuecomment-3288074364
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps changing any occurrence of pnpm prune to CI=true pnpm prune would be good enough

Yes, I think this is the safest solution. Hopefully it won't cause much trouble for new packages (which wouldn't be the case, if we set `CI=true` in the configHook). I'll subscribe to the upstream issue, maybe this behaviour will be reverted.
