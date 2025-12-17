From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.9.17 -> 0.9.18
Date: Wed, 17 Dec 2025 13:17:29 +0000
Message-ID: <471448.c3665317331@nixpkgs.nixlore.dev>
In-Reply-To: <471448@nixpkgs.nixlore.dev>
References: <471448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471448#issuecomment-3665317331
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage you can see by my nixpkgs-review that prek passed for this PR. I suppose it only broke on release-25.11, perhaps there is a backport of prek that we can send off?

It failed for me on both this PR and on the backport. It is passing on linux, but not on darwin.
