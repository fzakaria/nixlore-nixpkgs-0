From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm: refactor fetchDeps and configHook to top-level attributes
Date: Thu, 11 Dec 2025 19:51:56 +0000
Message-ID: <469437.c3643548255@nixpkgs.nixlore.dev>
In-Reply-To: <469437@nixpkgs.nixlore.dev>
References: <469437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469437#issuecomment-3643548255
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we decide that a `buildPnpmPackage` function should reduce the ugliness/boilerplate of using a different pnpm version, maybe it's better to postpone the treewide in a separate PR that includes both changes?
