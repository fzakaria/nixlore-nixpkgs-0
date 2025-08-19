From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: take custom priority for non-derivation paths
Date: Tue, 19 Aug 2025 06:29:01 +0000
Message-ID: <434810.c3199392249@nixpkgs.nixlore.dev>
In-Reply-To: <434810@nixpkgs.nixlore.dev>
References: <434810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434810#issuecomment-3199392249
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not just pass in `{ outPath = ...; meta.priority = ...; }`?
