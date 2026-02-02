From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mkgmap, mkgmap-splitter: migrate to by-name, modernize
Date: Mon, 02 Feb 2026 01:26:15 +0000
Message-ID: <485710.r3736962348@nixpkgs.nixlore.dev>
In-Reply-To: <485710@nixpkgs.nixlore.dev>
References: <485710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485710#pullrequestreview-3736962348
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

Please split the changes into separate commits. Most notably `testinput.nix` history is "lost" as there's a removed and added file. Updates to the patch, regenerating deps.nix, doing the by-name migration are a bit too much in a single commit.
