From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: auto-patchelf
Date: Tue, 12 May 2026 17:01:53 +0000
Message-ID: <519275.c4432895980@nixpkgs.nixlore.dev>
In-Reply-To: <519275@nixpkgs.nixlore.dev>
References: <519275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519275#issuecomment-4432895980
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue title should mention `vscode` (or any other affected package) and not `auto-patchelf`. The offending file is presumably in the `vscode` package.

Note the latest release of `pyelftools` was February 2025 (`0.32` used in nixpkgs), and there have been lots of fixes since, also to better handle "invalid" headers. This *may* be fixed upstream already. You could try with an updated `pyelftools` package (from git main) instead of the workaround in `auto-patchelf`.
