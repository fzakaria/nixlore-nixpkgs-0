From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: move back to a compiled build
Date: Fri, 23 Jan 2026 10:12:01 +0000
Message-ID: <479617.c3789496077@nixpkgs.nixlore.dev>
In-Reply-To: <479617@nixpkgs.nixlore.dev>
References: <479617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479617#issuecomment-3789496077
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll try removing it

Some parts are needed.

https://github.com/NixOS/nixpkgs/blob/b28963a6b5b595953c63d967c86edada5edc9b52/pkgs/by-name/op/opencode/package.nix#L106-L114

Here we link to files located in `node_modules/.bun`.
