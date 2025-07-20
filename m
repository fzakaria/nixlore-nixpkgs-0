From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: avoid manual throw
Date: Sun, 20 Jul 2025 13:59:33 +0000
Message-ID: <426878.c3094551110@nixpkgs.nixlore.dev>
In-Reply-To: <426878@nixpkgs.nixlore.dev>
References: <426878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426878#issuecomment-3094551110
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the other derivations, the throw or assert was landed on the derivation attributes related to install. I like that a lot as a default pattern.

I think you meant the license related asserts/throws. There it makes sense, because "accepting all unfree licenses" was not enough before anyway - there needed to be a specific license accepted as well.

Here, it would only create a second layer, without more information. The error message said "system not supported". The new error message says the same, but with more detail (listing the platforms etc.).
