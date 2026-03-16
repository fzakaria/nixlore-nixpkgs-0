From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otel-tui: init at 0.7.1
Date: Mon, 16 Mar 2026 22:59:31 +0000
Message-ID: <498432.rc2943455549@nixpkgs.nixlore.dev>
In-Reply-To: <498432.patch.34be3fbb872e@nixpkgs.nixlore.dev>
References: <498432@nixpkgs.nixlore.dev> <498432.patch.34be3fbb872e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498432#discussion_r2943455549
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otel-tui/package.nix b/pkgs/by-name/ot/otel-tui/package.nix

Lets use `finalAttrs` nixpkgs pattern instead of `rec` to avoid its drawbacks!
- #315337
```suggestion
buildGoModule (finalAttrs: {
```
