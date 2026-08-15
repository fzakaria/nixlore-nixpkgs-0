From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coin3d: link zlib instead of dlopening it at runtime
Date: Sat, 15 Aug 2026 20:06:47 +0000
Message-ID: <553049.r4944622072@nixpkgs.nixlore.dev>
In-Reply-To: <553049@nixpkgs.nixlore.dev>
References: <553049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553049#pullrequestreview-4944622072
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

No problem, thanks for fixing that. Fix seems to make sense to me. I'll note the upstream config also has [a number of other similar flags](https://github.com/coin3d/coin/blob/158a510310e82ca25bec3f7ad31e006d18b451ca/CMakeLists.txt#L103-L110) -- if you care about this package then perhaps it could be a good idea to go through those and see if any others should be set?

(nixpkgs-review running now.)

Reviewed-by: GraysonTinker <GraysonTinker@users.noreply.github.com>
