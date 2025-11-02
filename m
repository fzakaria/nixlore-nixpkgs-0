From: "ruffsl" <ruffsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-meta: custom remediation messages
Date: Sun, 02 Nov 2025 01:01:08 +0000
Message-ID: <456908.c3477034402@nixpkgs.nixlore.dev>
In-Reply-To: <456908@nixpkgs.nixlore.dev>
References: <456908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456908#issuecomment-3477034402
X-GitHub-Login: ruffsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you checked the Nixpkgs docs for CUDA? Seems like what you want is covered by `pkgsCuda` and `cudaPackages.pkgs`.

I think I found the one sentence that reference this, but are there any examples one can read? I think I'm only finding 5 examples at the moment in the wild:

https://github.com/search?q=language%3Anix+%2Fpkgs%5C.pkgsCuda%2F+-path%3Apkgs%2Ftop-level%2F*&type=code
