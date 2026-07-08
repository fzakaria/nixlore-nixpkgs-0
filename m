From: "DESPsyched" <DESPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] etcd_3_6: 3.6.12 -> 3.6.13, etcd_3_4: drop
Date: Wed, 08 Jul 2026 09:44:01 +0000
Message-ID: <537615.c4913488905@nixpkgs.nixlore.dev>
In-Reply-To: <537615@nixpkgs.nixlore.dev>
References: <537615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537615#issuecomment-4913488905
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> TIL: patroni has its own etcd v3 api implementation, python-etcd is only used for v2

Is that true? Because their `setup.py` requires it for both v2 and v3 ([ref](https://github.com/patroni/patroni/blob/v4.1.4/setup.py#L28)).
