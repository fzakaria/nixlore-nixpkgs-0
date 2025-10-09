From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harlequin: pin textual to 5.3.0 to fix runtime
Date: Thu, 09 Oct 2025 14:42:33 +0000
Message-ID: <446069.r3319353498@nixpkgs.nixlore.dev>
In-Reply-To: <446069@nixpkgs.nixlore.dev>
References: <446069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446069#pullrequestreview-3319353498
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I briefly tested the binary, changes look good!

The failure was caused by https://github.com/NixOS/nixpkgs/pull/439136, unfortunate that tests don't cover this.

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
