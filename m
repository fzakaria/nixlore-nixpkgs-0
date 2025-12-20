From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm: refactor fetchDeps and configHook to top-level attributes
Date: Sat, 20 Dec 2025 10:35:06 +0000
Message-ID: <469437.c3677706479@nixpkgs.nixlore.dev>
In-Reply-To: <469437@nixpkgs.nixlore.dev>
References: <469437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469437#issuecomment-3677706479
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm. Perhaps I should have used the customization interface, instead of updating args within the function call. I think I forgot to add parenthesis to the update.

~~That was my first instict too, but adding a `builtins.trace pnpm.version` inside `fetchPnpmDeps` gives me `9.15.9` for the new and old syntax, I'm confused.~~

Oops, yes you're right, that's the fix, can you open a PR?
