From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] louvain-community, arjun-cnf: fix build with cmake4
Date: Wed, 22 Oct 2025 13:06:13 +0000
Message-ID: <454506.c3432278776@nixpkgs.nixlore.dev>
In-Reply-To: <454506@nixpkgs.nixlore.dev>
References: <454506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454506#issuecomment-3432278776
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we do `cmakeFlags = [ "-DCMAKE_POLICY_VERSION_MINIMUM=3.10" ];` instead of patching the cmake files?
