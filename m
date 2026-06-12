From: "wariuccio" <wariuccio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_papra_26.4.0_=E2=86=92_26.5.0?=
Date: Fri, 12 Jun 2026 12:33:47 +0000
Message-ID: <530865.c4691294574@nixpkgs.nixlore.dev>
In-Reply-To: <530865@nixpkgs.nixlore.dev>
References: <530865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530865#issuecomment-4691294574
X-GitHub-Login: wariuccio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I spent some time looking into this but with limited success so far. I discovered that the issue with `sharp`/`node-addon-api` got introduced between 26.4.0 (version on nixpkgs) and 26.4.2. Broken diff here https://github.com/NixOS/nixpkgs/compare/master...wariuccio:nixpkgs:papra-26.4.2

That might allow us to address this issue separately from the pnpm upgrade to v11. I'm going to keep having a look but I am not very familiar with pnpm so any help is appreciated.

By the way @MiniHarinn any idea why https://github.com/NixOS/nixpkgs/pull/507696/changes#diff-bc9bb7ef22534ad63277945fab454f93390891f103e5ca8f6c98d6fd447e3786R96 didn't notify us of 26.4.1 and 26.4.2?
