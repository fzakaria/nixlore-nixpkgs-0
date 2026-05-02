From: "lopter" <lopter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libfyaml: fixed building issues
Date: Sat, 02 May 2026 03:02:57 +0000
Message-ID: <515614.c4362744342@nixpkgs.nixlore.dev>
In-Reply-To: <515614@nixpkgs.nixlore.dev>
References: <515614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515614#issuecomment-4362744342
X-GitHub-Login: lopter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have experience with autoconf / pkg-config, so I can't comment on the quality of the patch, but I can attest that applied over ab15b5d585fe3e94aebb8b4d8e09e3a3bbe1df53 it does fix the build failure documented in #514566 on `x86_64-darwin` and that it does not regress the build on `x86_64-linux`.
