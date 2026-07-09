From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] supertuxkart: updates for darwin and app experience
Date: Thu, 09 Jul 2026 16:32:20 +0000
Message-ID: <520901.c4927363670@nixpkgs.nixlore.dev>
In-Reply-To: <520901@nixpkgs.nixlore.dev>
References: <520901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520901#issuecomment-4927363670
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yo! Thanks for the review :)

You caught some weird stuff, my fault, made some bad assumptions for linux + tinygetttext was part of a larger refactor I discarded. Should have read this through closer.

When I checkout before my changes, it still has the line-spam, so that's just a weird build config. Could silence I believe...

We don't suddenly need libsquish, it had just been bundled. They provide a flag for it, and I think it provides more flexibility when using this package elsewhere (also the reason behind the move to passthru), this way, you can override libsquish if you so please.

Again, terrible communication from my end! I apologize.

Working screenshot:
https://github.com/user-attachments/assets/d86d66a4-b6d7-44a3-9857-ac9fd74aadd3
