From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llmster: init at 0.0.5-2
Date: Sun, 22 Feb 2026 13:54:46 +0000
Message-ID: <485978.rc2837876161@nixpkgs.nixlore.dev>
In-Reply-To: <485978.rc2836789405@nixpkgs.nixlore.dev>
References: <485978@nixpkgs.nixlore.dev> <485978.rc2836789405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485978#discussion_r2837876161
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llmster/package.nix b/pkgs/by-name/ll/llmster/package.nix

Tried it and doesn't work because it's not an SRI hash. I think using `sha512` is the only way to re-use the existing hashes provided by LM Studio.
