From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: switch builder to use extendMkDerivation pattern
Date: Sat, 10 Jan 2026 14:18:43 +0000
Message-ID: <478575.rc2678706077@nixpkgs.nixlore.dev>
In-Reply-To: <478575.r3646772267@nixpkgs.nixlore.dev>
References: <478575@nixpkgs.nixlore.dev> <478575.r3646772267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478575#discussion_r2678706077
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/builder/extras/patch-shared-libs-hook.nix b/pkgs/applications/editors/jetbrains/builder/extras/patch-shared-libs-hook.nix

Would it be possible to extract this hook to its own PR?

Some of the rebuilds are caused by switching to this new hook, so it would be easier to review this PR if that switch was already done.

_In theory_, the `extendMkDerivation` switch itself can be zero-rebuild. We can still debug that using `ci/eval` locally, but it's more effort 🙂
