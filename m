From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] k3s: update `k3s_1_32`, `k3s_1_33` and `k3s_1_34`
Date: Wed, 18 Feb 2026 09:18:17 +0000
Message-ID: <491421.c3919611210@nixpkgs.nixlore.dev>
In-Reply-To: <491421@nixpkgs.nixlore.dev>
References: <491421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491421#issuecomment-3919611210
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @maevii, sounds very reasonable and matches my assumptions.

The first commit now removes `k3s check-config` from the tests. We could add it back if upstream adapts the check script.

With this, all tests pass.

The update of `k3s_1_35` will be done after the next staging cycle.
