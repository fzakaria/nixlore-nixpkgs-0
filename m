From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: 1.4.8 -> 1.4.9.1
Date: Fri, 02 Jan 2026 10:24:09 +0000
Message-ID: <476163.c3705007820@nixpkgs.nixlore.dev>
In-Reply-To: <476163@nixpkgs.nixlore.dev>
References: <476163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476163#issuecomment-3705007820
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `testVersion` test is failing because [upstream forgot to update the version string in `Cargo.toml` from 1.4.8 to 1.4.9.1](https://github.com/matrix-construct/tuwunel/issues/250).  All the other tests pass just fine and this is a security thing, so I'm going to merge it even with this slight breakage in the tests.
