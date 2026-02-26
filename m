From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove fetcherVersion = 1 and 2 from fetchPnpmDeps
Date: Thu, 26 Feb 2026 16:40:08 +0000
Message-ID: <494184.c3967788551@nixpkgs.nixlore.dev>
In-Reply-To: <494184@nixpkgs.nixlore.dev>
References: <494184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494184#issuecomment-3967788551
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nice part about Nixpkgs is we can just mass migrate whenever we want to. There's no reason to wait if someone wants to put in the effort. There's no reason to be passive. 

I do think that rather than removing them immediately, letting them emit a warning for a release cycle is good for external consumers ("this will stop working in 26.11, please migrate" or something).
