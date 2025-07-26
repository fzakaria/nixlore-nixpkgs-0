From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] forgejo: 12.0.0 -> 12.0.1
Date: Sat, 26 Jul 2025 17:07:54 +0000
Message-ID: <428439.c3122162794@nixpkgs.nixlore.dev>
In-Reply-To: <428439@nixpkgs.nixlore.dev>
References: <428439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428439#issuecomment-3122162794
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~~bash
# nix-build -A forgejo.passthru.tests --system x86_64-linux
/nix/store/nhj2fpjsvj239yq5fwlygk9b3p37dkqj-vm-test-run-forgejo-mysql
/nix/store/lnizq2ni972w24cn5kjlfjags5cnayn1-vm-test-run-forgejo-postgres
/nix/store/r2n1zwphqkh0vmlyy279sxn08sb608c0-vm-test-run-forgejo-sqlite3

# nix-build -A forgejo.passthru.tests --system aarch64-linux
/nix/store/4fsz69ppi8fhaz08n9wnzvq2mzd8jfk1-vm-test-run-forgejo-mysql
/nix/store/ljk41d13x2dpp3r371flpz564m4jv3kc-vm-test-run-forgejo-postgres
/nix/store/wag4brqsmlvcimaq1nzvcz4dhsl8jka3-vm-test-run-forgejo-sqlite3
~~~
