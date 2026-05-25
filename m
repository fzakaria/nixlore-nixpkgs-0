From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tfenv: fix darwin `ggrep` lookup and writable config dir
Date: Mon, 25 May 2026 18:15:49 +0000
Message-ID: <521878.c4536281619@nixpkgs.nixlore.dev>
In-Reply-To: <521878@nixpkgs.nixlore.dev>
References: <521878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521878#issuecomment-4536281619
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tfenv.tests` does not eval. Proposed a minor fix as:
- https://github.com/NixOS/nixpkgs/pull/524121
