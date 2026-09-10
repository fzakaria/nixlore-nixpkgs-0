From: "workflow" <workflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vikunja-desktop: 2.3.0 -> 2.6.0
Date: Thu, 10 Sep 2026 20:32:41 +0000
Message-ID: <559323.c5625050411@nixpkgs.nixlore.dev>
In-Reply-To: <559323@nixpkgs.nixlore.dev>
References: <559323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559323#issuecomment-5625050411
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this work for you? When I build and open it just shows a blank white page.

Great catch thx! Looks like 2.6.0 introduced a [CSP](https://github.com/go-vikunja/vikunja/commit/a6e55b75858e46ddcb9350f00bcc9a568e293e60) that needs fixing at build time. 
At least my 2.5.0 didnt have this problem.

Should be working now, fixed and rebased in https://github.com/NixOS/nixpkgs/commit/4a76e8bf6696e38ce99b5f6eb90548f71b36d717
