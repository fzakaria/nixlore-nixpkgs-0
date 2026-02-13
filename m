From: "nemith" <nemith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.rapidfuzz
Date: Fri, 13 Feb 2026 16:04:34 +0000
Message-ID: <489271.c3897991914@nixpkgs.nixlore.dev>
In-Reply-To: <489271@nixpkgs.nixlore.dev>
References: <489271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489271#issuecomment-3897991914
X-GitHub-Login: nemith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting the same as @uncenter .   A bisect pointed me to https://github.com/NixOS/nixpkgs/commit/0c18b42 added #484624 (which also seems I am late to the party in this discovery.
