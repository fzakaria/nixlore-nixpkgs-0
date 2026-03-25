From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: 5.8.4 -> 5.9.0
Date: Wed, 25 Mar 2026 12:18:10 +0000
Message-ID: <502646.c4126132264@nixpkgs.nixlore.dev>
In-Reply-To: <502646@nixpkgs.nixlore.dev>
References: <502646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502646#issuecomment-4126132264
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should make the docs more clear.  The primary purpose of `staging-nixos` is to get changes which rebuild most NixOS tests but not much else (e.g. kernel updates).  Moreover, security-relevant updates can afford more leeway.  With `staging` you'd be waiting for about a month now to get into master/unstable.
