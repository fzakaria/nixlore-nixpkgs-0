From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.bindgenHook: use build platform headers for build-platform crates
Date: Tue, 06 Oct 2026 13:34:36 +0000
Message-ID: <570455.r5429156405@nixpkgs.nixlore.dev>
In-Reply-To: <570455@nixpkgs.nixlore.dev>
References: <570455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570455#pullrequestreview-5429156405
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM!

Verified that `pkgsCross.armv7l-hf-multiplatform.tree-sitter` fails before this fix and builds afterward.
A regression test would be a nice addition, though.

_Assisted-by: Codex (GPT-6 Astra)_

Reviewed-by: iamanaws <iamanaws@users.noreply.github.com>
