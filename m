From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torchtune: skip failing tests on x86_64-linux
Date: Fri, 23 Jan 2026 23:14:25 +0000
Message-ID: <482990.c3792974512@nixpkgs.nixlore.dev>
In-Reply-To: <482990@nixpkgs.nixlore.dev>
References: <482990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482990#issuecomment-3792974512
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this is caused by aotinductor (from torch) creating so with executable stack, is it possible to fix the root cause?
