From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swift on darwin
Date: Thu, 29 Jan 2026 17:59:59 +0000
Message-ID: <483584.c3819304802@nixpkgs.nixlore.dev>
In-Reply-To: <483584@nixpkgs.nixlore.dev>
References: <483584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483584#issuecomment-3819304802
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is there a timeline for swift 6? the issue has been open since september 2024. [#343210](https://github.com/NixOS/nixpkgs/issues/343210)

I’m targeting February, but that will depend on whether I encounter Linux blockers again. I hope not. I suspect last time was due to LLVM issues with overriding that have since been fixed.

Swift 6 has been a difficult update because the bootstrapping story is more complicated. I’m working to make Swift easier to maintain and take better advantage of existing packaging. Getting that all done takes time, but future updates should be a lot easier.
