From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] etcd_3_6: 3.6.12 -> 3.6.13, etcd_3_4: drop
Date: Wed, 01 Jul 2026 23:22:37 +0000
Message-ID: <537615.c4860817765@nixpkgs.nixlore.dev>
In-Reply-To: <537615@nixpkgs.nixlore.dev>
References: <537615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537615#issuecomment-4860817765
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, can't drop `etcd_3_4` because `python-etcd` is still very much dead... CC @de11n @despsyched for `patroni`: can you guys build without `python-etcd` perhaps? Then we should probably also drop that.
