From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] knot-resolver-manager_6: simplify handling of paths, including in the NixOS service
Date: Tue, 16 Dec 2025 13:25:32 +0000
Message-ID: <471340.c3660513926@nixpkgs.nixlore.dev>
In-Reply-To: <471340@nixpkgs.nixlore.dev>
References: <471340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471340#issuecomment-3660513926
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, nixfmt forcing a bit ugly format in one part here, but whatever.

I think this PR is a clear step forward.  After this we might consider e.g. about naming -manager vs. non-manager and/or making the non-manager derivation less prominent.  The reason is that with 6.x upstream expects everyone to use the `knot-resolver` + `kresctl` binaries from -manager, and the rest are considered internal implementation details really.
