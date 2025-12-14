From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] addDriverRunpath: fix for structuredAttrs
Date: Sun, 14 Dec 2025 14:58:01 +0000
Message-ID: <470731.r3575510926@nixpkgs.nixlore.dev>
In-Reply-To: <470731@nixpkgs.nixlore.dev>
References: <470731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470731#pullrequestreview-3575510926
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We should use the chance here to rewrite this thing with `makeSetupHook` and `replaceVars` - these `substituteAll` calls should really go away.

Also see https://github.com/NixOS/nixpkgs/issues/237216.
