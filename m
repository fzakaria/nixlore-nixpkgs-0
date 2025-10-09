From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kernel: fix clang builds
Date: Thu, 09 Oct 2025 08:32:14 +0000
Message-ID: <449516.c3384742807@nixpkgs.nixlore.dev>
In-Reply-To: <449516@nixpkgs.nixlore.dev>
References: <449516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449516#issuecomment-3384742807
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And you're sure you don't want pkgsLLVM? clangStdenv doesn't give you lld, but pkgsLLVM does.
