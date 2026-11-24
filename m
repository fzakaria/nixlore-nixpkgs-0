From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/rustc-wrapper: Enforce -crt-static and link-self-contained=no on dynamic musl
Date: Tue, 24 Nov 2026 16:31:26 +0000
Message-ID: <591914.c7137798570@nixpkgs.nixlore.dev>
In-Reply-To: <591914@nixpkgs.nixlore.dev>
References: <591914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591914#issuecomment-7137798570
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we unconditionally pass `link-self-contained=no`? That doesn't seem like something we ever want to happen.
