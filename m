From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swift on darwin
Date: Fri, 30 Jan 2026 02:20:48 +0000
Message-ID: <483584.c3821407140@nixpkgs.nixlore.dev>
In-Reply-To: <483584@nixpkgs.nixlore.dev>
References: <483584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483584#issuecomment-3821407140
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#485174 is my fix PR.  

> impure dev shell: fail 1/1

I think what was going on here was that building in the impure dev shell (at least on this particular machine) resulted in the "unable to load standard library for target" at the same point where it was crashing.  Fixing the crash exposed the error, but wasn't related.
