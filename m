From: "flaviut" <flaviut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdma-core: fix Python discovery when cross compiling
Date: Tue, 13 Oct 2026 17:43:33 +0000
Message-ID: <572620.c6151581467@nixpkgs.nixlore.dev>
In-Reply-To: <572620@nixpkgs.nixlore.dev>
References: <572620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572620#issuecomment-6151581467
X-GitHub-Login: flaviut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't seem there's any real use of pyverbs outside of academic research projects, but your point makes sense.

I've taken your advice, but used `pythonOnBuildForHost` instead which seems more idiomatic. I've also set it unconditionally: if it breaks somehow, I'd like both regular & cross builds to break the same way, in the spirit of "fail fast and loud."
