From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] pdudaemon: init at 1.1.1
Date: Tue, 28 Apr 2026 19:18:37 +0000
Message-ID: <514361.r4191729606@nixpkgs.nixlore.dev>
In-Reply-To: <514361@nixpkgs.nixlore.dev>
References: <514361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514361#pullrequestreview-4191729606
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Change is [acceptable for release](https://github.com/NixOS/nixpkgs/blob/4f5227c3cd154525a0ccd7de1fe1fb697d5e03d0/CONTRIBUTING.md#changes-acceptable-for-releases) as it only _adds_ a new package, NixOS module, and NixOS test 
- Verified that the only difference between the backported PR and this PR is the `finalAttrs` vs `rec` difference (because `buildPythonApplication` doesn't support `finalAttrs` on 25.11)
- Verified that all of `pdudaemon{,.tests}` build on `x86_64-linux`

Reviewed-by: thunze <thunze@users.noreply.github.com>
