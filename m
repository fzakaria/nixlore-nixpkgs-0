From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp3: 1.12.0 -> 1.13.0
Date: Wed, 24 Sep 2025 13:37:55 +0000
Message-ID: <445771.c3328501106@nixpkgs.nixlore.dev>
In-Reply-To: <445771@nixpkgs.nixlore.dev>
References: <445771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445771#issuecomment-3328501106
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fetcher got swapped to fetchurl in staging-next so will conflict + probably becomes a mass rebuild there as curl depends on this

https://github.com/NixOS/nixpkgs/commit/ec4f85c13da0afd23885dd1e9a2f6d7f381b9a46
