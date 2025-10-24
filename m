From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: reindex VectorChord indices
Date: Fri, 24 Oct 2025 18:02:27 +0000
Message-ID: <454606.c3444287470@nixpkgs.nixlore.dev>
In-Reply-To: <454606@nixpkgs.nixlore.dev>
References: <454606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454606#issuecomment-3444287470
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but probably fails if the extension is not loaded, I'll check

That's fine, we can condition it on `enableVectorchord`.
