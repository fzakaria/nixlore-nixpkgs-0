From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nmap: fix static build
Date: Thu, 30 Jul 2026 21:39:15 +0000
Message-ID: <526970.c5136538173@nixpkgs.nixlore.dev>
In-Reply-To: <526970@nixpkgs.nixlore.dev>
References: <526970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526970#issuecomment-5136538173
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`das` and `wordlists` are broken on master -- looks like it's those new python metadata assertion hooks; unrelated to this PR.
