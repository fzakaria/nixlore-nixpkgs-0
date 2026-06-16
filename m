From: "dmitmel" <dmitmel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-langservers-extracted: extract directly from vscodium
Date: Tue, 16 Jun 2026 00:02:59 +0000
Message-ID: <531798.c4713551734@nixpkgs.nixlore.dev>
In-Reply-To: <531798@nixpkgs.nixlore.dev>
References: <531798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531798#issuecomment-4713551734
X-GitHub-Login: dmitmel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that vscode-langservers-extracted used to provide the external packages that were `require()`d by the language servers, as they were bundled without including their own dependencies. I'm pretty sure that it is no longer necessary.
