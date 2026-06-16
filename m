From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublime4: drop openssl_1_1
Date: Tue, 16 Jun 2026 08:27:11 +0000
Message-ID: <531298.c4716483180@nixpkgs.nixlore.dev>
In-Reply-To: <531298@nixpkgs.nixlore.dev>
References: <531298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531298#issuecomment-4716483180
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, I wonder if we should perhaps mark the `sublime4-dev` broken as well to communicate it differs in functionality from upstream. Maybe something like
> 
> > We have removed Python 3.3 package support ahead of upstream schedule but if you do not use any old packages, this should just work.

I wouldn't want to mark it *broken* since most of the editor is working, but it sounds like an important enough change to emit a warning, I'm not sure how well the plugin ecosystem migrated to newer python.
