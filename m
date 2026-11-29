From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: propagate default npmPruneFlags
Date: Sun, 29 Nov 2026 19:39:52 +0000
Message-ID: <560838.r6104461887@nixpkgs.nixlore.dev>
In-Reply-To: <560838@nixpkgs.nixlore.dev>
References: <560838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560838#pullrequestreview-6104461887
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

With this change, `vscode-js-debug` needs `npmPruneFlags = [ ];`. Otherwise its `--include=dev` install flag overrides prune's `--omit=dev`, so it ships its dev dependencies.
