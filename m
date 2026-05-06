From: "kero0" <kero0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] klogg: init at 24.11.0
Date: Wed, 06 May 2026 00:29:38 +0000
Message-ID: <517072.c4384226919@nixpkgs.nixlore.dev>
In-Reply-To: <517072@nixpkgs.nixlore.dev>
References: <517072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517072#issuecomment-4384226919
X-GitHub-Login: kero0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm packaging this as a tool that I use pretty often and I saw a package request here that was closed so I figured I'd give it a shot.

I'm not sure if this is the right way to handle CPM packages. I did try building all dependencies separately and patching to use `find_package()` instead, but that caused a lot of headaches and this ended up just being easier.
