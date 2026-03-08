From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] groff: 1.23.0 -> 1.24.1
Date: Sun, 08 Mar 2026 08:39:07 +0000
Message-ID: <481765.c4018652868@nixpkgs.nixlore.dev>
In-Reply-To: <481765@nixpkgs.nixlore.dev>
References: <481765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481765#issuecomment-4018652868
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happy to report that with the latest changes to this PR `nixpkgs-review pr 481765 -p gnulib -p gnutls -p findutils -p coreutils -p gss` succeeds for all platforms except `x86_64`, where the build takes too long and is aborted after 6 hours, for details see nixpkgs-gha-review workflow [22640544198 attempt #3](https://github.com/afh/nixpkgs-review-gha/actions/runs/22640544198).

Friendly ping to @reckenrode, @toon, @trofi, and @wegank asking what might still be necessary before getting an approving review and getting this merged.
