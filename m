From: "solonovamax" <solonovamax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: improve performance of ld-wrapper
Date: Wed, 28 Oct 2026 00:07:51 +0000
Message-ID: <553221.c6456902201@nixpkgs.nixlore.dev>
In-Reply-To: <553221@nixpkgs.nixlore.dev>
References: <553221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553221#issuecomment-6456902201
X-GitHub-Login: solonovamax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the issue I encountered was due to having a large number of unique paths
so doing them all at once rather than one at a time offered a significant speedup.

your version still does it one at a time, so the performance is still likely sub-par.
