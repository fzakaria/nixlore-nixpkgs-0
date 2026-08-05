From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-cuda: add fractal, gtksourceview, inkscape, newsflash, papers, waybar
Date: Wed, 05 Aug 2026 09:10:58 +0000
Message-ID: <548611.c5189880996@nixpkgs.nixlore.dev>
In-Reply-To: <548611@nixpkgs.nixlore.dev>
References: <548611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548611#issuecomment-5189880996
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cache mismatch was caused by stylix overriding gtksourceview, these packages don't change with cudaSupport (at least for now).
