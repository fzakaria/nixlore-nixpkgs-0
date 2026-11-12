From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [backport 26.05] matrix-hookshot: 7.6.0 -> 7.6.2
Date: Thu, 12 Nov 2026 08:49:26 +0000
Message-ID: <587069.c6819077294@nixpkgs.nixlore.dev>
In-Reply-To: <587069@nixpkgs.nixlore.dev>
References: <587069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587069#issuecomment-6819077294
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes in the first commit differ, since the build failure that it also fixed didn't happen in 26.05 (it was introduced by changes to the cargo setup hook, which weren't backported).
