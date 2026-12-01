From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] howard-hinnant-date: enable strictDeps, __structuredAttrs, modernize
Date: Tue, 01 Dec 2026 14:04:59 +0000
Message-ID: <595415.r6132769931@nixpkgs.nixlore.dev>
In-Reply-To: <595415@nixpkgs.nixlore.dev>
References: <595415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595415#pullrequestreview-6132769931
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cleanup looks great, and thanks for verifying the CA hash equivalence. Could you please also verify a cross-compilation canary (e.g. aarch64-multiplatform) still builds and passes the new passthru tests? That will be sufficient testing to merge IMO.
