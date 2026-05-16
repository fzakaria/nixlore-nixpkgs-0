From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update Oracle GraalVM hashes and URLs to version 25.0.2
Date: Sat, 16 May 2026 22:53:16 +0000
Message-ID: <495505.c4468460638@nixpkgs.nixlore.dev>
In-Reply-To: <495505@nixpkgs.nixlore.dev>
References: <495505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495505#issuecomment-4468460638
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, I didn't read the guidelines before this. I'm currently unable to access the git command-line, meaning I can't rebase it myself. Would closing and manually merging be an option?
> 
> Thanks!

I would create a new PR, update to Oracle GraalVM 25.0.3 see https://github.com/advisories/GHSA-9m62-hmpm-rr2m, and remove the `x86_64-darwin`package -- if it's unsupported we should remove it.
