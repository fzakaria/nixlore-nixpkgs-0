From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calendar-cli: fix build on darwin
Date: Sat, 04 Jul 2026 21:03:08 +0000
Message-ID: <497560.c4883798129@nixpkgs.nixlore.dev>
In-Reply-To: <497560@nixpkgs.nixlore.dev>
References: <497560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497560#issuecomment-4883798129
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The recommended approach is to initialize a new, empty $HOME directory rather than utilizing the existing one, as this prevents interference from residual configuration files.

Feel free to add this as a patch, and maybe open an upstream PR.
