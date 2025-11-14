From: "ayushthoren" <ayushthoren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.proton-core: fix build with bcrypt 72-byte limit
Date: Fri, 14 Nov 2025 17:10:18 +0000
Message-ID: <461528.c3533744423@nixpkgs.nixlore.dev>
In-Reply-To: <461528@nixpkgs.nixlore.dev>
References: <461528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461528#issuecomment-3533744423
X-GitHub-Login: ayushthoren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, my bad. I got rid of the truncation and instead fixed the test itself (it should expect an `Exception` of type `ValueError`).
