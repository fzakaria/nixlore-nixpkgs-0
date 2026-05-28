From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm: convert to alias
Date: Thu, 28 May 2026 16:17:28 +0000
Message-ID: <522535.c4566071347@nixpkgs.nixlore.dev>
In-Reply-To: <522535@nixpkgs.nixlore.dev>
References: <522535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522535#issuecomment-4566071347
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When nixpkgs CI evals a PR aliases are disabled. So basically nixpkgs CI will catch and prevent usage of the alias

That's good to know, thanks :)

Isn't the current `aliases.nix` file meant to deprecate packages? I think keeping a long term alias to latest would be nice (which is why other packages like `nodejs` put the "alias" in `all-packages.nix` IIUC). Won't automated scripts turn this alias into a warning and throw later? I'm not sure if it's still being used as I heard there will be another form of aliases.
