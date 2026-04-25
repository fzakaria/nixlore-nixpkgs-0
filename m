From: "Notarin" <Notarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: expanded error message when no options defined
Date: Sat, 25 Apr 2026 22:31:23 +0000
Message-ID: <512256.c4320718217@nixpkgs.nixlore.dev>
In-Reply-To: <512256@nixpkgs.nixlore.dev>
References: <512256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512256#issuecomment-4320718217
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually looking back on this, the last line doesn't make total sense, since we know for sure there are no options declared.
I think it makes sense to drop the last line entirely, and thus will.`

If the user misspells the the option in config, then they will receive a far more helpful message that is context aware.
