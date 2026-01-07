From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: improve support for structuredAttrs
Date: Wed, 07 Jan 2026 19:44:40 +0000
Message-ID: <471993.c3720482288@nixpkgs.nixlore.dev>
In-Reply-To: <471993@nixpkgs.nixlore.dev>
References: <471993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471993#issuecomment-3720482288
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't look any deeper here, but I don't see any changes to places where `makeFlags` / `makeFlagsArray` are consumed. From experience, chances are high that something would be wrong where that happens. The calls to `makeFlagsArray+=(...)` look more than fine.
