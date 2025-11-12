From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kubernetes: invalid IPv6 host
Date: Wed, 12 Nov 2025 13:24:41 +0000
Message-ID: <456143.c3521929791@nixpkgs.nixlore.dev>
In-Reply-To: <456143@nixpkgs.nixlore.dev>
References: <456143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456143#issuecomment-3521929791
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think, historically with Kubernetes in nixpkgs, incidents like this are rare, although there might of course be many such we never discover. Re the latter, I would probably vote for "more testing" regardless of pinning or not. I think I prefer to keep the go toolchain as-is in nixpkgs to not introduce maintenance overhead and to not deviate from how other go-things are built here.

I can help write tests as well :)
