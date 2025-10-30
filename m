From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.9.5 -> 0.9.6
Date: Thu, 30 Oct 2025 22:47:16 +0000
Message-ID: <456974.c3470543326@nixpkgs.nixlore.dev>
In-Reply-To: <456974@nixpkgs.nixlore.dev>
References: <456974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456974#issuecomment-3470543326
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Diff LGTM. Why's uv suddenly a major rebuild, due to uv-build?

IIRC, it's because it is a dependency of all `home-assistant` tests...
