From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.semgrep: fix `semgrep-core` patchelf and pin mcp
Date: Fri, 30 Oct 2026 19:27:13 +0000
Message-ID: <580821.rc4427694392@nixpkgs.nixlore.dev>
In-Reply-To: <580821@nixpkgs.nixlore.dev>
References: <580821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580821#discussion_r4427694392
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/semgrep/semgrep-core.nix b/pkgs/development/python-modules/semgrep/semgrep-core.nix

 Can we minimize the diff by keeping the order the same?
Also, use a separate commit for each package.
