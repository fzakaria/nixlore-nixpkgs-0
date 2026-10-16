From: "midnightveil" <midnightveil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microkit-sdk: init at 2.3.1
Date: Fri, 16 Oct 2026 23:57:13 +0000
Message-ID: <572133.c6226957731@nixpkgs.nixlore.dev>
In-Reply-To: <572133@nixpkgs.nixlore.dev>
References: <572133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572133#issuecomment-6226957731
X-GitHub-Login: midnightveil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't it common for nixpkgs to prefer building from source rather than downloading pre-built binaries?

Sure, but if you also should not do a build for multiple architectures because it requires evaluating several pkgsCross instances for the cross compilers, then this makes the builds useless if various boards are randomly missing.
