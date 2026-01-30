From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh: fails to build with dynamic dhcp hostname
Date: Fri, 30 Jan 2026 06:31:30 +0000
Message-ID: <484623.c3822102153@nixpkgs.nixlore.dev>
In-Reply-To: <484623@nixpkgs.nixlore.dev>
References: <484623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484623#issuecomment-3822102153
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my proposal, evals fqdn hostname at run-time, should keep the initial intention of https://github.com/NixOS/nixpkgs/pull/223214 but not static at build-time, results in dynamic runtime correct value 

https://github.com/NixOS/nixpkgs/pull/485244
