From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbao: patch to allow in-store plugin binaries
Date: Mon, 27 Apr 2026 10:00:51 +0000
Message-ID: <513848.c4325997371@nixpkgs.nixlore.dev>
In-Reply-To: <513848@nixpkgs.nixlore.dev>
References: <513848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513848#issuecomment-4325997371
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am a bit nervous about potential security issues.

Having said that, it looks like this check has been there since the very beginning, and might be overly paranoid.

And I can't think of any issues myself.

https://github.com/openbao/openbao/commit/ac519abecf06348e6e35828533985874a7007bb4#diff-3a01767027f547971b29faa241c1097525a3a5a7f3ae9d747877117238226cc5R78
