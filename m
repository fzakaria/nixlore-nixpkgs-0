From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mruby: apply patch for CVE-2025-7207
Date: Thu, 13 Nov 2025 18:53:19 +0000
Message-ID: <450791.r3461214343@nixpkgs.nixlore.dev>
In-Reply-To: <450791@nixpkgs.nixlore.dev>
References: <450791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450791#pullrequestreview-3461214343
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm able to reproduce the error on master; it's not introduced by this change.  Also I understand it now: some of the tests try to listen on localhost and that doesn't work in the darwin sandbox.

Reviewed-by: nicknovitski <nicknovitski@users.noreply.github.com>
