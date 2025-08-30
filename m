From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: fix darwin build, drop node-pty
Date: Sat, 30 Aug 2025 04:35:37 +0000
Message-ID: <438157.c3238940788@nixpkgs.nixlore.dev>
In-Reply-To: <438157@nixpkgs.nixlore.dev>
References: <438157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438157#issuecomment-3238940788
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems to work fine, here. Thanks. The only thing I'm wondering, do we want to just make it conditional patching for darwin so Linux user's can use it, still?

Sorry forgot to address this comment,  in current form node-pty wasn't used on Linux either,  need to look into why we install optional dependencies in buildNpmPacakge
