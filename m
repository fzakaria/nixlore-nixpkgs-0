From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bentopdf: init at 1.11.2, nixos/bentopdf: init, nixosTests.bentopdf: init
Date: Sat, 07 Feb 2026 19:43:03 +0000
Message-ID: <484169.c3865163316@nixpkgs.nixlore.dev>
In-Reply-To: <484169@nixpkgs.nixlore.dev>
References: <484169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484169#issuecomment-3865163316
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar it's related to this comment instead: https://github.com/NixOS/nixpkgs/pull/484169#discussion_r2731290724
Recent versions of bentopdf have `file:` dependencies, which can't currently be used by prefetch-npm-deps
