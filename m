From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Static buffer overflow in deprecated nis_local_principal
Date: Fri, 01 May 2026 12:34:23 +0000
Message-ID: <512407.c4359283833@nixpkgs.nixlore.dev>
In-Reply-To: <512407@nixpkgs.nixlore.dev>
References: <512407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512407#issuecomment-4359283833
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NIS is built by default (they removed the `--enable-obsolete-nsl` flag at some point), but in its own shared library.
However, none of that is enabled by default and accortding to https://nvd.nist.gov/vuln/detail/CVE-2026-5358 it's questionable if this is exploitable and relevant at all. Having only an advisory without a patch from upstream confirms that. Closing.
