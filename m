From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: 1.54.0 -> 1.56.1
Date: Tue, 09 Dec 2025 15:32:21 +0000
Message-ID: <460313.c3632883352@nixpkgs.nixlore.dev>
In-Reply-To: <460313@nixpkgs.nixlore.dev>
References: <460313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460313#issuecomment-3632883352
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ndarilek are you using the version from this pr in your flake setup? If so can you run it with PLAYWRIGHT_MCP_USER_DATA_DIR env variable set to some persistent directory? I think it might solve your problem with session persistency. Overall I just made MCP package to work for simple queries like "check the weather on that website" so it defenitely might not work properly for your use cases and that need to be fixed.
