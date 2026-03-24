From: "Guekka" <Guekka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcpkg-tool: use structuredAttrs instead of passAsFile
Date: Tue, 24 Mar 2026 07:05:08 +0000
Message-ID: <502715.c4115898467@nixpkgs.nixlore.dev>
In-Reply-To: <502715@nixpkgs.nixlore.dev>
References: <502715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502715#issuecomment-4115898467
X-GitHub-Login: Guekka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not familiar with it either. But it looks like this is happening in the context of a global refactoring. Here is relevant documentation: [Nix PR](https://github.com/NixOS/nix/pull/7714)

So, what's happening here is that we get a shell variable corresponding to the value of our attribute `vcpkgWrapper`, and we read from it
