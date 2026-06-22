From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpmConfigHook: allow opt-out
Date: Mon, 22 Jun 2026 15:34:41 +0000
Message-ID: <534242.r4545688239@nixpkgs.nixlore.dev>
In-Reply-To: <534242@nixpkgs.nixlore.dev>
References: <534242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534242#pullrequestreview-4545688239
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please add an entry in in `doc/hooks/pnpm.section.md`, a short one liner similar to [dontNpmBuild](https://github.com/NixOS/nixpkgs/blob/6704321200b77212e5cda9c496d64735ea29a052/doc/hooks/npm-build-hook.section.md#dontnpmbuild-npm-build-hook-dont) would be nice.

Interesting that not even `buildNpmPackage` has this, should we add it in another PR?

I'm not sure about your use case in https://github.com/NixOS/nixpkgs/pull/534220, without disabling the config hook I don't see `pnpmConfigHook` logs by rebuilding `netbird` or `netbird.goModules` and they build without this flag.
