From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama{,-cpu,-cuda,-rocm,-vulkan}: use strictDeps and structuredAttrs, migrate variants to by-name
Date: Wed, 09 Dec 2026 11:11:49 +0000
Message-ID: <580724.c7549101116@nixpkgs.nixlore.dev>
In-Reply-To: <580724@nixpkgs.nixlore.dev>
References: <580724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580724#issuecomment-7549101116
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not fond of this change - it adds 48 lines of code with zero value.

Structured args have been added in https://github.com/NixOS/nixpkgs/pull/594289 + https://github.com/NixOS/nixpkgs/pull/596611
