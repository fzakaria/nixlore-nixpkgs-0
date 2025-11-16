From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses.plugins: Remove Apache ivyde, iyvderv, ivyant and ivy plugins
Date: Sun, 16 Nov 2025 13:58:31 +0000
Message-ID: <461935.c3538782348@nixpkgs.nixlore.dev>
In-Reply-To: <461935@nixpkgs.nixlore.dev>
References: <461935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461935#issuecomment-3538782348
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh right, if we add such throws as aliases, we need to conditionally add them based on `config.allowAliases`, otherwise CI complains about it during the full evaluation. Pushed a commit to fix that.
