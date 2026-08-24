From: "Masrepus" <Masrepus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.ha_mcp_tools: Install Python module via Nix instead of UV
Date: Mon, 24 Aug 2026 20:09:49 +0000
Message-ID: <556183.c5400728799@nixpkgs.nixlore.dev>
In-Reply-To: <556183@nixpkgs.nixlore.dev>
References: <556183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556183#issuecomment-5400728799
X-GitHub-Login: Masrepus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JamieMagee in case there is some other way you got this to work in its current form I'm happy to abandon the PR, but when investigating the failure on my machine, it looked like there simply was no way to bypass the UV installation attempt without code changes 🤔
