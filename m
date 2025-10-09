From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xss-lock: fix build with cmake 4
Date: Thu, 09 Oct 2025 16:27:47 +0000
Message-ID: <450286.c3386606011@nixpkgs.nixlore.dev>
In-Reply-To: <450286@nixpkgs.nixlore.dev>
References: <450286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450286#issuecomment-3386606011
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The patch approach is better because when the fix is merged upstream and we update the version, the patch will fail to apply, giving us a clear signal to remove it.

I think the `--replace-fail` flag will fail when it doesn't find the exact `"cmake_minimum_required(VERSION 2.8)"` string anymore.

I don't really mind either solution, but this seems like more hassle for the exact same result. Also, upstream hasn't been active for several years at this point...
