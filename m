From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] semgrep: 1.145.0 -> 1.152.0
Date: Sat, 28 Feb 2026 15:18:38 +0000
Message-ID: <492489.rc2867560022@nixpkgs.nixlore.dev>
In-Reply-To: <492489.patch.934f40ee8732@nixpkgs.nixlore.dev>
References: <492489@nixpkgs.nixlore.dev> <492489.patch.934f40ee8732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492489#discussion_r2867560022
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-threading/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-threading/default.nix

This should be added in its own commit: `python3Packages.opentelemetry-instrumentation-threading: init`.
