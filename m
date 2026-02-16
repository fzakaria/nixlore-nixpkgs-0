From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-02-08
Date: Mon, 16 Feb 2026 09:22:36 +0000
Message-ID: <488406.c3907328474@nixpkgs.nixlore.dev>
In-Reply-To: <488406@nixpkgs.nixlore.dev>
References: <488406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488406#issuecomment-3907328474
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see #490978 as blocking the merging of this, as in the current state, setups that rely on channels would need to rebuild everything that makes use of `stdenv` or `mkHook`.
