From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: fix cross build for windows platforms
Date: Sun, 04 Jan 2026 17:31:44 +0000
Message-ID: <476283.c3708274839@nixpkgs.nixlore.dev>
In-Reply-To: <476283@nixpkgs.nixlore.dev>
References: <476283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476283#issuecomment-3708274839
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I wouldn't have mind if you had kept the condition as is, but the truth is that I'd too prefer to remove the condition altogether and target `staging`. I guess that since your are cross building to Windows, you already build 'the world' for it and this won't make a big difference to you. You can also use an overlay on a more stable branch instead.
