From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.reqif: fix runtime dependency, minor cleanup
Date: Fri, 29 Aug 2025 18:42:06 +0000
Message-ID: <437894.r3169708921@nixpkgs.nixlore.dev>
In-Reply-To: <437894@nixpkgs.nixlore.dev>
References: <437894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437894#pullrequestreview-3169708921
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please move stuff in `propagatedBuildInputs` also into `dependencies`. Also no longer depends on `beautifulsoup4`.
