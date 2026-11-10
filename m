From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcap: Fix cross compilation
Date: Tue, 10 Nov 2026 16:00:11 +0000
Message-ID: <586194.r5844993933@nixpkgs.nixlore.dev>
In-Reply-To: <586194@nixpkgs.nixlore.dev>
References: <586194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586194#pullrequestreview-5844993933
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yeah with our cross changes, the compiler derivation's env vars reflect what the compiler was built with rather than what the compiler will be building for. Which just due to the nature of derivations you cannot expect anything else.

Reviewed-by: RossSmyth <RossSmyth@users.noreply.github.com>
