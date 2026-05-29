From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: restate: cargoHash produces different hashes on each build
Date: Fri, 29 May 2026 13:08:43 +0000
Message-ID: <525097.c4575420140@nixpkgs.nixlore.dev>
In-Reply-To: <525097@nixpkgs.nixlore.dev>
References: <525097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525097#issuecomment-4575420140
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Basically as https://github.com/NixOS/nixpkgs/issues/100498#issuecomment-1846499310 mentions, dropping the `.git` would be the easiest way to ensure determinism. Odd that that's not the default.
