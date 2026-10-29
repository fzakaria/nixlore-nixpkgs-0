From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: fix pnpmDeps.hash
Date: Thu, 29 Oct 2026 01:50:14 +0000
Message-ID: <580341.c6485655504@nixpkgs.nixlore.dev>
In-Reply-To: <580341@nixpkgs.nixlore.dev>
References: <580341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580341#issuecomment-6485655504
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
pnpmDeps = fetchPnpmDeps {
  inherit (finalAttrs) pname version src;
  pnpm = pnpm_11;
  fetcherVersion = 5;
  hash = "sha256-vfT7XfFxStx1+nBa5fHFhdAOJ7lTRR8a7OSvfl/ZzxA=";
};
```
it's produced a third hash. can we keep this and backport it too?
