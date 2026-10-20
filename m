From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verible: fix build in darwin sandbox
Date: Tue, 20 Oct 2026 18:06:17 +0000
Message-ID: <576185.c6297727740@nixpkgs.nixlore.dev>
In-Reply-To: <576185@nixpkgs.nixlore.dev>
References: <576185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576185#issuecomment-6297727740
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/576494 <-- I believe this is the correct fix for the problem. No need to relax sandbox, just do patchShebangs in preConfigure phase for one script, this also applies for Clang builds also in Linux, not just Darwin
