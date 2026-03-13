From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/rustc-wrapper: use explicit substitution instead of substituteAll
Date: Fri, 13 Mar 2026 08:58:45 +0000
Message-ID: <485294.c4053681856@nixpkgs.nixlore.dev>
In-Reply-To: <485294@nixpkgs.nixlore.dev>
References: <485294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485294#issuecomment-4053681856
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, even for defaultArgs.  Otherwise you end up passing extra arguments to substituteInPlace!  (The escaping is for the build script, not to end up in the wrapper.)
