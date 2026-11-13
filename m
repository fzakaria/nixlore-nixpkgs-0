From: "Korvox" <Korvox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openssl fails in 70-test_quic_multistream.t, script_88
Date: Fri, 13 Nov 2026 06:17:36 +0000
Message-ID: <454706.c6845760990@nixpkgs.nixlore.dev>
In-Reply-To: <454706@nixpkgs.nixlore.dev>
References: <454706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454706#issuecomment-6845760990
X-GitHub-Login: Korvox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hitting this too and looking upstream[ it seems like this test is time sensitive](https://github.com/openssl/openssl/issues/27356) so on some hardware will fail. Trying to figure out an elegant way to disable it on my setup, the package here has one test that it rm's when cross compiling in the post script so that might be the avenue for me to fix this.
