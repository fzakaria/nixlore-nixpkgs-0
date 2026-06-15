From: "dmitmel" <dmitmel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-langservers-extracted: extract directly from vscodium
Date: Mon, 15 Jun 2026 23:56:11 +0000
Message-ID: <531798.c4713518523@nixpkgs.nixlore.dev>
In-Reply-To: <531798@nixpkgs.nixlore.dev>
References: <531798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531798#issuecomment-4713518523
X-GitHub-Login: dmitmel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, there is a version of typescript in `resources/app/extensions/node_modules/typescript/`. I guess you can put it somewhere beside the script of html language server? Also, do we even need to use the `node_modules` from the upstream vscode-langservers-extracted?
