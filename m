From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: enable strictDeps, rework mirrorsFile
Date: Thu, 20 Aug 2026 23:09:26 +0000
Message-ID: <552662.c5363171580@nixpkgs.nixlore.dev>
In-Reply-To: <552662@nixpkgs.nixlore.dev>
References: <552662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552662#issuecomment-5363171580
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added another variant that uses `writeText` if that is preferred @ShamrockLee 
Will rewrite git history depending on what we want in the end, but I'm keeping my commits for now.

Edit: ok, surprising twist, `error: attribute 'writeText' missing` on Darwin? It's getting late, I'll look into that later (if this is a general direction I need to continue looking at).
