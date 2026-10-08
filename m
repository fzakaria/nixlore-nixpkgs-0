From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltrace: 0.7.91 -> 0.8.1
Date: Thu, 08 Oct 2026 00:31:01 +0000
Message-ID: <571555.c6049651112@nixpkgs.nixlore.dev>
In-Reply-To: <571555@nixpkgs.nixlore.dev>
References: <571555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571555#issuecomment-6049651112
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned by https://github.com/NixOS/nixpkgs/pull/451132#issuecomment-4009137113, it may be best to just disable the checkPhase. When reviewing this, determine if the workaround logic makes sense to keep around (note that ltrace fails on master due to a failing test).
