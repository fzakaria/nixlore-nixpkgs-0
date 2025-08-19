From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: take custom priority for non-derivation paths
Date: Tue, 19 Aug 2025 07:37:07 +0000
Message-ID: <434810.c3199585461@nixpkgs.nixlore.dev>
In-Reply-To: <434810@nixpkgs.nixlore.dev>
References: <434810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434810#issuecomment-3199585461
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm convinced that `{ outPath = ...; and meta.priority = ...; }` is the unified and currently-supported way to achieve the priority specification for non-derivation paths.

I'm closing this PR for now. People who is interested in this proposal could reopen the PR or open a new one.
