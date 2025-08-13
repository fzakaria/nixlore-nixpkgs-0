From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] go,buildGoModule: 1.24 -> 1.25; go_1_23,buildGo123Module: remove
Date: Wed, 13 Aug 2025 12:59:06 +0000
Message-ID: <433348.c3183822250@nixpkgs.nixlore.dev>
In-Reply-To: <433348@nixpkgs.nixlore.dev>
References: <433348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433348#issuecomment-3183822250
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

etcd is not ready.
- Last release uses Go 1.23: https://github.com/etcd-io/etcd/blob/v3.6.4/.go-version
- I worry etcd will be (continuously) one release delayed than the expectation here.
  https://github.com/etcd-io/etcd/issues/20458
