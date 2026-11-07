From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zotero (aarch64-darwin)
Date: Sat, 07 Nov 2026 17:09:09 +0000
Message-ID: <584186.c6710445277@nixpkgs.nixlore.dev>
In-Reply-To: <584186@nixpkgs.nixlore.dev>
References: <584186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584186#issuecomment-6710445277
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra doesn't build zotero anymore, as it depends on the unfree and insecure marked Firefox 140.
The darwin sandbox issue was also found and a fix contributed in https://github.com/NixOS/nixpkgs/pull/582165.
