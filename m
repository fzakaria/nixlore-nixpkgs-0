From: "moeleak" <moeleak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ltrace: vendor GCC 15 and GCC 16 test fixes
Date: Mon, 05 Oct 2026 14:18:11 +0000
Message-ID: <569799.c5996339525@nixpkgs.nixlore.dev>
In-Reply-To: <569799@nixpkgs.nixlore.dev>
References: <569799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569799#issuecomment-5996339525
X-GitHub-Login: moeleak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> yes, we always want to vendor patches from open MRs, as if the MR is force pushed or updated it can be garbage collected. please vendor the patch (you can use the same text as https://gitlab.com/cespedes/ltrace/-/merge_requests/112.patch), and just link to the upstream MR in a comment as you already have done.

However, the existing GCC 15 trace-clone test fix is also not vendored. Should we vendor it?
