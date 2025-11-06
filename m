From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] arc_unpacker: fix aarch64 build
Date: Thu, 06 Nov 2025 08:54:50 +0000
Message-ID: <458984.c3495952481@nixpkgs.nixlore.dev>
In-Reply-To: <458984@nixpkgs.nixlore.dev>
References: <458984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458984#issuecomment-3495952481
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. It appears the new test code that I added for non-x86_64 platforms were okay with libc++, but not libstdc++. It's now fixed.
