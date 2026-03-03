From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero: facilitate using mainProgram on darwin
Date: Tue, 03 Mar 2026 22:32:10 +0000
Message-ID: <491451.c3993975604@nixpkgs.nixlore.dev>
In-Reply-To: <491451@nixpkgs.nixlore.dev>
References: <491451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491451#issuecomment-3993975604
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eclairevoyant I removed `wrapGAppsHook3` from Darwin and make `makeBinaryWrapper` conditional on Darwin.

@rebmit I moved the wrapper step to `postFixup`.

Any additional feedback?
