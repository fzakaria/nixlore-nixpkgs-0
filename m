From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.tabula-py: read_pdf throws No JVM shared library file (libjvm.so) found
Date: Fri, 25 Jul 2025 03:08:42 +0000
Message-ID: <428214.c3116235393@nixpkgs.nixlore.dev>
In-Reply-To: <428214@nixpkgs.nixlore.dev>
References: <428214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428214#issuecomment-3116235393
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirming that adding `pkgs.openjdk` to my `shell.nix` fixes the issue. This likely needs fixing in the expression itself.
