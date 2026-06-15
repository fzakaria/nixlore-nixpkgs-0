From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cdparanoia-iii: fix build on darwin, add maintainer `olduser101`
Date: Mon, 15 Jun 2026 18:09:16 +0000
Message-ID: <519402.c4710917962@nixpkgs.nixlore.dev>
In-Reply-To: <519402@nixpkgs.nixlore.dev>
References: <519402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519402#issuecomment-4710917962
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We really want to keep patches being applied unconditionally if possible. This will hide the fact that the patches get broken when we do a upgrade. Instead of removing the Linux guard patch can we change it to `__linux__ || __darwin__` or something?
