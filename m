From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.s390x.hello
Date: Fri, 25 Jul 2025 20:43:30 +0000
Message-ID: <428260.c3120291224@nixpkgs.nixlore.dev>
In-Reply-To: <428260@nixpkgs.nixlore.dev>
References: <428260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428260#issuecomment-3120291224
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rust probably should also exclude `s390x`:
- https://github.com/NixOS/nixpkgs/pull/420797
