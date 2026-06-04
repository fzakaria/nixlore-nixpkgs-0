From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: logseq: fails to start with "ReferenceError: regexpCode is not defined" (ajv typo introduced during build)
Date: Thu, 04 Jun 2026 17:25:28 +0000
Message-ID: <505694.c4624580854@nixpkgs.nixlore.dev>
In-Reply-To: <505694@nixpkgs.nixlore.dev>
References: <505694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505694#issuecomment-4624580854
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The upstream ajv 8.17.1 source has the correct spelling (function regexpCode), so this typo is introduced during the nixpkgs build process (possibly by yarn/node dependency resolution or patching).

...Or by the bitflip due to the lack of ECC RAM
