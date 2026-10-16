From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.vectorchord: fix forced system libraries
Date: Fri, 16 Oct 2026 12:03:43 +0000
Message-ID: <574739.r5547510318@nixpkgs.nixlore.dev>
In-Reply-To: <574739@nixpkgs.nixlore.dev>
References: <574739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574739#pullrequestreview-5547510318
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diffoscope says the package before and after this patch is exactly the same 🤔 

https://docs.rs/crate/libsqlite3-sys/0.38.2 says the "bundled" feature, which vectorchord is using, forces the vendored sqlite version to be built
