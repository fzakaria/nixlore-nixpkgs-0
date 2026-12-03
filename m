From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMozillaMach: fix ESR 140 again
Date: Thu, 03 Dec 2026 13:29:10 +0000
Message-ID: <597052.c7379885766@nixpkgs.nixlore.dev>
In-Reply-To: <597052@nixpkgs.nixlore.dev>
References: <597052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597052#issuecomment-7379885766
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see any need to delay.  FF 140 evals back to a cached hash and the two newer versions don't change the hash by this PR.
