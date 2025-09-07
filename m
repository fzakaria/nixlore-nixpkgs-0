From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monocle: 0.8.0 -> 0.9.0
Date: Sun, 07 Sep 2025 13:04:42 +0000
Message-ID: <440336.c3263762780@nixpkgs.nixlore.dev>
In-Reply-To: <440336@nixpkgs.nixlore.dev>
References: <440336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440336#issuecomment-3263762780
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for some reason this failing test on x86_64-darwin is passing again without any changes?

(its trying to query bgpkit asn expecting 400644 but returned 0)
