From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: fix pkgsStatic on aarch64-darwin
Date: Sat, 31 Jan 2026 10:57:14 +0000
Message-ID: <484571.c3828150928@nixpkgs.nixlore.dev>
In-Reply-To: <484571@nixpkgs.nixlore.dev>
References: <484571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484571#issuecomment-3828150928
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I've stated before, in general, I'm not in favor of appeasing build systems in this manner. With the external interpreter, we did find a solution that, in particular, did not involve making hadrian believe we were natively compiling in order to get pkgsStatic to work, so we should really try to continue in this direction.

Especially matching on the config alone is an ugly hack that breaks the expectations of Nixpkgs users.
