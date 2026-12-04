From: "ilian" <ilian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpcs3: build against llvm_22
Date: Fri, 04 Dec 2026 12:44:15 +0000
Message-ID: <596944.r6189138994@nixpkgs.nixlore.dev>
In-Reply-To: <596944@nixpkgs.nixlore.dev>
References: <596944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596944#pullrequestreview-6189138994
X-GitHub-Login: ilian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I reproduced the issue on master  with "Use LLVM CPU" set to `alderlake`/`raptorlake`. I confirmed that this fixes the issue. Thanks!

Reviewed-by: ilian <ilian@users.noreply.github.com>
