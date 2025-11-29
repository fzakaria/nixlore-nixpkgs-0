From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: victorialogs
Date: Sat, 29 Nov 2025 15:48:33 +0000
Message-ID: <466261.c3591764372@nixpkgs.nixlore.dev>
In-Reply-To: <466261@nixpkgs.nixlore.dev>
References: <466261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466261#issuecomment-3591764372
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to switch explicitly to 1.25 go version (124 is default on 25.05), like done in Victoriametrics already.

Likely i broke that with the last PR that removed the to greedy go.mod patch with just patching the go patch version. 

I'll provide a pr later (if no one else is faster)
