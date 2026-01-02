From: "clakoclast" <clakoclast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: oculante
Date: Fri, 02 Jan 2026 07:16:51 +0000
Message-ID: <475989.c3704651994@nixpkgs.nixlore.dev>
In-Reply-To: <475989@nixpkgs.nixlore.dev>
References: <475989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475989#issuecomment-3704651994
X-GitHub-Login: clakoclast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the error log suggests, one of oculante's dependencies `libaom-sys` is failing to build. Upstream has an [existing issue](https://github.com/njaard/libavif-rs/issues/122) which mentions this [pull request](https://github.com/njaard/libavif-rs/pull/121) that may be a fix.

The GCC 15 upgrade is probably unrelated.
