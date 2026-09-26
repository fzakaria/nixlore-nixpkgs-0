From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: keep Darwin builds sandboxed
Date: Sat, 26 Sep 2026 18:13:08 +0000
Message-ID: <566625.c5848638189@nixpkgs.nixlore.dev>
In-Reply-To: <566625@nixpkgs.nixlore.dev>
References: <566625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566625#issuecomment-5848638189
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah ok, so it's just about substituion from binary caches and having to build the package locally. You're right that this currently needs `sandbox = false;` or `sandbox = "relaxed";`
