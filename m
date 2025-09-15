From: "dav-wolff" <dav-wolff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lldap: make more overridable. call runHook; use finalAttrs for frontend
Date: Mon, 15 Sep 2025 06:22:13 +0000
Message-ID: <443064.c3290653660@nixpkgs.nixlore.dev>
In-Reply-To: <443064@nixpkgs.nixlore.dev>
References: <443064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443064#issuecomment-3290653660
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I was overriding the frontend to include resources that are currently loaded from third-party CDNs. I'm planning to also open a PR for this after getting the code cleaned up a bit. I believe it would make sense to include in nixpkgs as the upstream does the same by default in their docker image.
