From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero: facilitate using mainProgram on darwin
Date: Wed, 04 Mar 2026 06:12:09 +0000
Message-ID: <491451.c3995540525@nixpkgs.nixlore.dev>
In-Reply-To: <491451@nixpkgs.nixlore.dev>
References: <491451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491451#issuecomment-3995540525
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Installation could not be completed because an error occurred.
> > Error: couldn't open library /nix/store/4n8cx3yq5xxvcyi3hi3rmwawnbpxvaq8-zotero-8.0.2/Applications/Zotero.app/Contents/Resources/integration/word-for-mac/libZoteroWordIntegration.dylib: Cannot get error from NSPR.

This error has happened to me on the first start as well, but already before this PR. It is unrelated to this change. I have to take the blame for that.
