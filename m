From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/cygwin: add cross bootstrap tools
Date: Tue, 24 Feb 2026 01:56:30 +0000
Message-ID: <475998.c3948431484@nixpkgs.nixlore.dev>
In-Reply-To: <475998@nixpkgs.nixlore.dev>
References: <475998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475998#issuecomment-3948431484
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Ideally, this would use something similar to the linux minimal-bootstrap path to bootstrap fully from source without using the `bootstrap-files` mechanism, for reproducibility and auditability reasons. Is there any way to do that with Cygwin?
> 
> I'm sure it's possible, but I think it's premature when the only stdenv currently doing it is x86 linux. I suspect we'd want to refactor and share a lot of linux/minimal-bootstrap. I don't think cygwin is the platform we want to use to build that abstraction. Darwin or freebsd would probably be better.

Very fair, then feel free to discard my comments. The work here looks good!
