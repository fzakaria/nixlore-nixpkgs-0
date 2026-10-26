From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] go_1_{26,27}: stop misusing build script environment variables
Date: Mon, 26 Oct 2026 22:33:30 +0000
Message-ID: <565635.c6428921556@nixpkgs.nixlore.dev>
In-Reply-To: <565635@nixpkgs.nixlore.dev>
References: <565635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565635#issuecomment-6428921556
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing that would be useful would be to write some passthru tests that fail before this PR and pass afterwards. Either build failures, hitting them with `file` and the arch is wrong, or [disallowedReferences](https://nix.dev/manual/nix/2.18/language/advanced-attributes#adv-attr-disallowedReferences).

Also just comments explaining why we are using host for target & such.
