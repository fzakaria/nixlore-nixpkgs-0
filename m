From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckstation: revert removal and update to latest version
Date: Sun, 05 Oct 2025 16:28:24 +0000
Message-ID: <444821.c3369166560@nixpkgs.nixlore.dev>
In-Reply-To: <444821@nixpkgs.nixlore.dev>
References: <444821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444821#issuecomment-3369166560
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re: @SuperSandro2000 

I've applied all recommendations, thank you for reviewing.

Re: @h7x4 

I've removed all patches, so there's no portion of the duckstation's source code within nixpkgs which is a concern I also had. Packages like duckstation with complicating licenses were designed to deny source-based binary distributions. However, derivations should not apply since the software itself will not be distributed until the derivation is evaluated by a really existing Nix system.
