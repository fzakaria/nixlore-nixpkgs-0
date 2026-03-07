From: "babeuh" <babeuh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multiviewer-for-f1: fix updateScript
Date: Sat, 07 Mar 2026 00:50:49 +0000
Message-ID: <497406.rc2898558346@nixpkgs.nixlore.dev>
In-Reply-To: <497406.rc2898539514@nixpkgs.nixlore.dev>
References: <497406@nixpkgs.nixlore.dev> <497406.rc2898539514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497406#discussion_r2898558346
X-GitHub-Login: babeuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multiviewer-for-f1/package.nix b/pkgs/by-name/mu/multiviewer-for-f1/package.nix

I assume `update-source-version` doesn't manage to find it because the `id` field is in a `let` block.

Downside is the path is hardcoded (save for the last part I've kept consistent there with the rest of the script), I'm unsure if there's a clean way to work around this
