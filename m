From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia.withPackages: fix precompile strictness and bump registry
Date: Thu, 05 Nov 2026 10:54:44 +0000
Message-ID: <571467.r5783741652@nixpkgs.nixlore.dev>
In-Reply-To: <571467@nixpkgs.nixlore.dev>
References: <571467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571467#pullrequestreview-5783741652
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on x86_64-linux. Registry bump resolves packages cleanly and `strict=true` properly guards against broken transitive dependencies during `julia.withPackages` builds. Merges cleanly with #569972. LGTM!

Reviewed-by: taranarmo <taranarmo@users.noreply.github.com>
