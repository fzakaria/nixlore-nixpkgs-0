From: "wjjunyor" <wjjunyor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/onlyoffice: fix nginx syntax error
Date: Thu, 18 Sep 2025 15:54:55 +0000
Message-ID: <444037.c3308269163@nixpkgs.nixlore.dev>
In-Reply-To: <444037@nixpkgs.nixlore.dev>
References: <444037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444037#issuecomment-3308269163
X-GitHub-Login: wjjunyor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have opted for `more_set_headers` since `add_header` was leading to conflicts with previous headers set by nginx module - causing build errors. 

In this case, since it is a sintax correction should resolve the issue without further problems. 

Trying to built it here.
