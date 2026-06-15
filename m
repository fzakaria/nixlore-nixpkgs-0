From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebsockets: Fix darwin dylib install names
Date: Mon, 15 Jun 2026 12:53:40 +0000
Message-ID: <531947.c4708118546@nixpkgs.nixlore.dev>
In-Reply-To: <531947@nixpkgs.nixlore.dev>
References: <531947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531947#issuecomment-4708118546
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect the driftnet build errors to be unrelated to the changes in this PR as driftnet unconditionally includes the `byteswap` header, which is non-existent on Darwin.
