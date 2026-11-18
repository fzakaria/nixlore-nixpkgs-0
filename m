From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [26.05] qtwebengine: 6.11.2 -> 6.140.0
Date: Wed, 18 Nov 2026 10:33:45 +0000
Message-ID: <589789.c6975958348@nixpkgs.nixlore.dev>
In-Reply-To: <589789@nixpkgs.nixlore.dev>
References: <589789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589789#issuecomment-6975958348
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is ... really invasive. Can we fix it to use the system cert store instead?

It already does, but it somehow still trusts those certificates. See https://github.com/NixOS/nixpkgs/pull/584791#issuecomment-6884456345
