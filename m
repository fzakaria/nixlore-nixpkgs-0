From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mcp: 1.12.4 -> 1.13.0
Date: Wed, 20 Aug 2025 17:11:22 +0000
Message-ID: <434398.c3207328707@nixpkgs.nixlore.dev>
In-Reply-To: <434398@nixpkgs.nixlore.dev>
References: <434398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434398#issuecomment-3207328707
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That gradio package looks like it requires a _bunch_ of RAM to complete it's checkPhase...

Ah thats explains it. It's annoying that `gradio` only appears to use mcp in its optional test suite. Any mcp bump is going trigger a not so useful derivation change in that package.
