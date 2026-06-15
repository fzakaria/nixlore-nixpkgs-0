From: "dmitmel" <dmitmel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-langservers-extracted: extract directly from vscodium
Date: Mon, 15 Jun 2026 23:41:47 +0000
Message-ID: <531798.c4713425996@nixpkgs.nixlore.dev>
In-Reply-To: <531798@nixpkgs.nixlore.dev>
References: <531798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531798#issuecomment-4713425996
X-GitHub-Login: dmitmel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The html language server fails to start for me, it crashes with the following error message on start:
```
Request initialize failed with message: Cannot read properties of undefined (reading 'JS')
```
@CathalMullan can you confirm this or does `vscode-html-language-server` work for you?
