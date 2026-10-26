From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-26.05] beamPackages: inject cacert trust stores for deps that bundle root CA stores
Date: Mon, 26 Oct 2026 10:27:22 +0000
Message-ID: <579058.c6413774404@nixpkgs.nixlore.dev>
In-Reply-To: <579058@nixpkgs.nixlore.dev>
References: <579058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579058#issuecomment-6413774404
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realised that this actually copies the cert store. We shouldn't do this but do symlinks. If we ever want to have automated scanning for this kind of problem, the scanner would detect this as a false positive. I'll open something for `master` and amend here…
