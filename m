From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zennotes-desktop: 2.39.0 -> 2.45.0
Date: Mon, 31 Aug 2026 19:22:38 +0000
Message-ID: <558431.c5483331404@nixpkgs.nixlore.dev>
In-Reply-To: <558431@nixpkgs.nixlore.dev>
References: <558431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558431#issuecomment-5483331404
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adibhanna can you add this to package.nix?
```
  preBuild = ''
    # node_modules/.bin is created after patchShebangs, so need to run it again
    patchShebangs apps/desktop/node_modules
  '';
```
