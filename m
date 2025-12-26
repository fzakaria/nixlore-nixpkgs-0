From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] versionCheckHook: use current coreutils env
Date: Fri, 26 Dec 2025 14:00:14 +0000
Message-ID: <474203.c3692908251@nixpkgs.nixlore.dev>
In-Reply-To: <474203@nixpkgs.nixlore.dev>
References: <474203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474203#issuecomment-3692908251
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was getting an "env: unrecognized option '--argv0=less'" error when using a package that used this hook in the bootstrap sequence.

Could you give an example for a package in the bootstrap sequence that would not fail thanks to the changes here? Will you be using a different `env` implementation or something?
