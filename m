From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: fetch SSH submodules as HTTPS
Date: Thu, 14 Aug 2025 14:15:20 +0000
Message-ID: <433681.c3188618062@nixpkgs.nixlore.dev>
In-Reply-To: <433681@nixpkgs.nixlore.dev>
References: <433681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433681#issuecomment-3188618062
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not entirely sure but I lean towards "this will usually work and be useful". When also considering GitHub rejects unauthenticated SSH requests with "make sure you have access to the repository" or similar, SSH submodules are entirely unusable even when depending on OpenSSH in Nixpkgs right now.

Oh you mean generally across Git forges... The regex might need some more work (e.g. sourcehut has ~ in the username and I'm not sure if this regex handles that correctly) but the basic pieces of a URL are the same so hopefully it would work
