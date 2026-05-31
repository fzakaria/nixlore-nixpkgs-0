From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] podman-desktop: patch for deadlock on darwin
Date: Sun, 31 May 2026 06:06:47 +0000
Message-ID: <526224.c4585886314@nixpkgs.nixlore.dev>
In-Reply-To: <526224@nixpkgs.nixlore.dev>
References: <526224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526224#issuecomment-4585886314
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you mind taking a look while in draft? @booxter 

I've been running the patch for ~24h, and so far I didn't get any new deadlocks/crashes.
Also, I've opted to exclude some of my changes from the initial commit, as I've realised they made zero sense. 😂 

--

Also, given that this is upstream issue not a Nix one, I'd understand if you don't want to see this in the nixpkgs. Anyhow I have a solution for myself, and rest that are on darwin might want to reap the benefit of it, as this is 100% replicable issue on a few different darwin versions _(personally tested on 15.x and 26.x)_.
