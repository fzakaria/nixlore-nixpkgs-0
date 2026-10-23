From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openssl_4_1: init at 4.1.0
Date: Fri, 23 Oct 2026 13:53:26 +0000
Message-ID: <562276.c6366508437@nixpkgs.nixlore.dev>
In-Reply-To: <562276@nixpkgs.nixlore.dev>
References: <562276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562276#issuecomment-6366508437
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropping OpenSSL 4_0 will break `pkgs/by-name/au/autopen/tests/default.nix`. Please add an additional commit letting it build again, after changing 4_0 to become 4_1 in the first commit. My suggestion just meant to keep the bump and the fix in separate commits instead of one.
