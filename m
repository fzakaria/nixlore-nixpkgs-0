From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] windows.sdk: init at 17.14.9+36310.24.-july.2025-
Date: Mon, 28 Jul 2025 17:25:11 +0000
Message-ID: <429005.c3128252742@nixpkgs.nixlore.dev>
In-Reply-To: <429005@nixpkgs.nixlore.dev>
References: <429005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429005#issuecomment-3128252742
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could split the $out/sdk and $out/crt directories to separate derivations, but since they are both just some headers, and there is rarely a reason one would never want both of them, I don't see too much of a point in doing so.
