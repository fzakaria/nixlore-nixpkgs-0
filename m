From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: fix cygwin build
Date: Fri, 05 Dec 2025 20:19:39 +0000
Message-ID: <468210.c3618461818@nixpkgs.nixlore.dev>
In-Reply-To: <468210@nixpkgs.nixlore.dev>
References: <468210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468210#issuecomment-3618461818
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this one can go straight to `master`?

Yeah, looks like.  Switched.

FYI this package actually did build successfully on cygwin, but it didn't output a shared lib or implib.
