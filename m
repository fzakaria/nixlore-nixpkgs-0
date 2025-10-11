From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.docling-core: 2.48.2 -> 2.48.4
Date: Sat, 11 Oct 2025 18:23:45 +0000
Message-ID: <448942.c3393567889@nixpkgs.nixlore.dev>
In-Reply-To: <448942@nixpkgs.nixlore.dev>
References: <448942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448942#issuecomment-3393567889
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting #445699 removes the error in docling-parse (and gives others, alas.)

UPDATE: The situation is wierder than that. It looks like we're affected by https://github.com/nlohmann/json/issues/4864#issuecomment-3177858411
