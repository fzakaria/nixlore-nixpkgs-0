From: "thelolcoder2007" <thelolcoder2007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubin: init at 0.1.0
Date: Fri, 27 Nov 2026 14:25:43 +0000
Message-ID: <594083.c7220770098@nixpkgs.nixlore.dev>
In-Reply-To: <594083@nixpkgs.nixlore.dev>
References: <594083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594083#issuecomment-7220770098
X-GitHub-Login: thelolcoder2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you add a `meta.platforms`? This is generally regarded as good practice, since this package might not build on all ABIs. Even if it builds on all platforms, you should still set it to `lib.platforms.all`. For all platforms, and what platform strings they evaluate to, see https://github.com/NixOS/nixpkgs/blob/master/lib/platforms/generated.json
