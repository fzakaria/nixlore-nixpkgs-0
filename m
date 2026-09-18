From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] importNpmLock.npmConfigHook: don't print symlinks being canonicalised
Date: Fri, 18 Sep 2026 10:08:19 +0000
Message-ID: <564501.c5728500645@nixpkgs.nixlore.dev>
In-Reply-To: <564501@nixpkgs.nixlore.dev>
References: <564501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564501#issuecomment-5728500645
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To elaborate on the impact of this logging line: it seems to be responsible for 90GiB out of 220GiB of build logs for our CI jobs.
