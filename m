From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-blosc2: fix heap buffer overflow in zfp compressors
Date: Sun, 22 Nov 2026 13:14:40 +0000
Message-ID: <591157.c7079669741@nixpkgs.nixlore.dev>
In-Reply-To: <591157@nixpkgs.nixlore.dev>
References: <591157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591157#issuecomment-7079669741
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've cherry-picked this commit into #591727 so we can elide them into one rebuild. Please review (I don't have access to a good aarch64-darwin machine)
