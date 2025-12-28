From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmd-server: init at 0.13.0
Date: Sun, 28 Dec 2025 17:51:30 +0000
Message-ID: <474652.r3614772822@nixpkgs.nixlore.dev>
In-Reply-To: <474652@nixpkgs.nixlore.dev>
References: <474652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474652#pullrequestreview-3614772822
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

few small additions but looks good to me otherwise. thank you for your contribution! nice work!

(side note: having pname and src in the let block is a bit unorthodox but since its purely stylistic its just a personal nitpick. my preference is to put them inside `buildGoModule` and just have the version in the let block, but this isn't a blocking request and you can leave it how it is if you prefer)
