From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv-bootstrap-tools: Fix lib*_asneeded problem on gcc16
Date: Sat, 25 Jul 2026 22:33:45 +0000
Message-ID: <545658.c5080859217@nixpkgs.nixlore.dev>
In-Reply-To: <545658@nixpkgs.nixlore.dev>
References: <545658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545658#issuecomment-5080859217
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can confirm that this also fixes `stdenvBootstrapTools.{x86_64-unknown-linux-gnu,x86_64-unknown-linux-musl,aarch64-unknown-linux-musl,i686-unknown-linux-gnu}.test` which were failing before (though i think some of the x86_64 and i686 ones are unused as we have minimal-bootstrap for those)
