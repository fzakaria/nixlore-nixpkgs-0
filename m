From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux: fix cross
Date: Fri, 01 Aug 2025 15:53:51 +0000
Message-ID: <429588.c3145031191@nixpkgs.nixlore.dev>
In-Reply-To: <429588@nixpkgs.nixlore.dev>
References: <429588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429588#issuecomment-3145031191
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it is. I'm looking into it. Adding `rustPlatform.bindgenHook` fixes it, but ideally bindgen would just link the library…
