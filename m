From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] etcd_3_6: 3.6.12 -> 3.6.13, etcd_3_4: drop
Date: Thu, 02 Jul 2026 03:25:32 +0000
Message-ID: <537615.c4861900417@nixpkgs.nixlore.dev>
In-Reply-To: <537615@nixpkgs.nixlore.dev>
References: <537615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537615#issuecomment-4861900417
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ugh, can't drop etcd_3_4 because python-etcd is still very much dead

~~Only tests in python-etcd are dependent on etcd_3_4, I'm using patroni with etcd 3.6 just fine~~

TIL: patroni has its own etcd v3 api implementation, python-etcd is only used for v2
