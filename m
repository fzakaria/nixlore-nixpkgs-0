From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luarocks-packages-updater: support fetchSubmodules
Date: Wed, 08 Apr 2026 21:47:38 +0000
Message-ID: <495416.c4209887764@nixpkgs.nixlore.dev>
In-Reply-To: <495416@nixpkgs.nixlore.dev>
References: <495416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495416#issuecomment-4209887764
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can't we enable fetchSubmodules for every plugin to avoid a special case ? I think I tried it but it was causing issues, just cnat remember which.

Hmm.. not sure if it makes sense to just brute fetch all submodules in all repos. Most of the time it would be a no-op, I think. But, theoretically it could be an issue with weirder repositories.
