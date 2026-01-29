From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hockeypuck: add NGI team
Date: Thu, 29 Jan 2026 11:33:17 +0000
Message-ID: <485003.r3722158370@nixpkgs.nixlore.dev>
In-Reply-To: <485003@nixpkgs.nixlore.dev>
References: <485003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485003#pullrequestreview-3722158370
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

I would like to see `hockeypuck-web` to be moved to `hockeypuck.passthru.frontend` and live alongside `hockeypuck/package.nix` as it is not used by anyone else (even in that case `hockeypuck.passthru.frontend` would suffice), but its not related to this pr in anyway.

Reviewed-by: phanirithvij <phanirithvij@users.noreply.github.com>
