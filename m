From: "Holiu618" <Holiu618@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.websockify
Date: Thu, 22 Oct 2026 18:22:51 +0000
Message-ID: <577350.c6348089130@nixpkgs.nixlore.dev>
In-Reply-To: <577350@nixpkgs.nixlore.dev>
References: <577350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577350#issuecomment-6348089130
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's because jwcrypto v1.57 enforces key sizes in https://github.com/latchset/jwcrypto/commit/54550de3ad75aeec79b009ffa734a88ace71f705
