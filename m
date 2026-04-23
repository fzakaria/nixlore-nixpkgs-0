From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tidal-for-mac: Add native macOS Tidal client
Date: Thu, 23 Apr 2026 18:03:50 +0000
Message-ID: <512749.r4164726910@nixpkgs.nixlore.dev>
In-Reply-To: <512749@nixpkgs.nixlore.dev>
References: <512749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512749#pullrequestreview-4164726910
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I completely missed that a `.app` is not an archive format but simply a directory. Generally we avoid operating on `$src` since it prevents using intervening phases like `patchPhase`. This should resolve the issue.
