From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xray: 26.9.9 -> 26.10.31
Date: Mon, 02 Nov 2026 22:21:05 +0000
Message-ID: <576986.r5744161228@nixpkgs.nixlore.dev>
In-Reply-To: <576986@nixpkgs.nixlore.dev>
References: <576986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576986#pullrequestreview-5744161228
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see a couple downstream uses of pkgs.v2ray-rules-dat in https://github.com/search?type=code&q=-repo%3Anixos%2Fnixpkgs+lang%3Anix+-is%3Afork+v2ray-rules-dat but it is unclear to me whether they are correct after this PR. If you see no legitimate use of v2ray-rules-dat then i propose we drop it here.
