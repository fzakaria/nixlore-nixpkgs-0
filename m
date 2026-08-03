From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastapi: 0.139.0 -> 0.141.1
Date: Mon, 03 Aug 2026 21:08:54 +0000
Message-ID: <548924.c5171736362@nixpkgs.nixlore.dev>
In-Reply-To: <548924@nixpkgs.nixlore.dev>
References: <548924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548924#issuecomment-5171736362
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for making the PR ! I can confirm this fixes the `get_body_field() got an unexpected keyword argument 'body_params'` issue that the recent update of fastapi-pagination introduced.
