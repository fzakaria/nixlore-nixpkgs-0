From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/traefik: add WorkingDirectory
Date: Sun, 10 Aug 2025 11:10:35 +0000
Message-ID: <432214.c3172552431@nixpkgs.nixlore.dev>
In-Reply-To: <432214@nixpkgs.nixlore.dev>
References: <432214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432214#issuecomment-3172552431
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cfg.workDir` should be added to the `ReadOnlyPaths` if it's not the default value of `cfg.dataDir`. we also probably don't need to make the working directory configurable but that was already discussed in the previous thread.
