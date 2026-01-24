From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/pkg-config-wrapper: prepare for structuredAttrs
Date: Sat, 24 Jan 2026 10:50:10 +0000
Message-ID: <472654.c3794452328@nixpkgs.nixlore.dev>
In-Reply-To: <472654@nixpkgs.nixlore.dev>
References: <472654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472654#issuecomment-3794452328
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm tempted to merge this and iterate, if it builds / works.

How tempted, exactly? :)

Analogously to https://github.com/NixOS/nixpkgs/pull/473943 I've changed the "manual" wrapping process to use `--replace-fail` instead of `--subst-var-by` .
