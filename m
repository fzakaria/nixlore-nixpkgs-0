From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: take custom priority for non-derivation paths
Date: Tue, 19 Aug 2025 07:34:09 +0000
Message-ID: <434810.c3199577212@nixpkgs.nixlore.dev>
In-Reply-To: <434810@nixpkgs.nixlore.dev>
References: <434810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434810#issuecomment-3199577212
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not just pass in `{ outPath = ...; meta.priority = ...; }`?

I had thought that people would need to write `{ outPath = ...; meta = { priority = ...; }; }`.
