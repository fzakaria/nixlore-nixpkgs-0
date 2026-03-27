From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre-web: fix build by relaxing wand dependency
Date: Fri, 27 Mar 2026 17:27:43 +0000
Message-ID: <503253.c4144148867@nixpkgs.nixlore.dev>
In-Reply-To: <503253@nixpkgs.nixlore.dev>
References: <503253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503253#issuecomment-4144148867
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the consideration and clarification, @ambroisie. I've added `wand` to `pythonRelaxDeps` and it works.
