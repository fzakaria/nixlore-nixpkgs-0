From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: fix pnpmDeps.hash
Date: Thu, 29 Oct 2026 02:15:15 +0000
Message-ID: <580341.c6486022171@nixpkgs.nixlore.dev>
In-Reply-To: <580341@nixpkgs.nixlore.dev>
References: <580341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580341#issuecomment-6486022171
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossSmyth I'm getting
```console
error: hash mismatch in fixed-output derivation '/nix/store/k9b4w8q236v2r3bay6cc0j6i235zdw66-n8n-pnpm-deps.drv':
         specified: sha256-vfT7XfFxStx1+nBa5fHFhdAOJ7lTRR8a7OSvfl/ZzxA=
            got:    sha256-+34Wj9oDSsSEOLXfS/h0U9n1lXaG4KoXsP/yLxUDuGI=
```
for x86_64-linux.

My original hash is from `aarch64-darwin`
