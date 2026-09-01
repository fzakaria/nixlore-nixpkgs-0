From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigsum: unpin buildGo125Module
Date: Tue, 01 Sep 2026 14:16:55 +0000
Message-ID: <558796.r5079143383@nixpkgs.nixlore.dev>
In-Reply-To: <558796@nixpkgs.nixlore.dev>
References: <558796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558796#pullrequestreview-5079143383
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thank you! i was trying to do the same thing (since go 1.25 is now end-of-life and will likely be removed from nixpkgs soon), but i missed a few of the patches. diff looks good, and i can confirm this builds fine on {x86_64,aarch64}-linux.
