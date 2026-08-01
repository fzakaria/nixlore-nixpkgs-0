From: "t0yv0" <t0yv0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sage: sage-tests take too long to run (24+ hrs) on aarch64-darwin
Date: Sat, 01 Aug 2026 20:16:15 +0000
Message-ID: <545650.c5153234262@nixpkgs.nixlore.dev>
In-Reply-To: <545650@nixpkgs.nixlore.dev>
References: <545650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545650#issuecomment-5153234262
X-GitHub-Login: t0yv0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Submitted upstream, #548190 adds to nixpkgs temporarily.

Now I am rerunning full sage builds with all the fixes; unfortunately it does not quite work yet. There are a few flakes that do not seem to isolate themselves easily; that is they do not repro in isolation.

https://gist.githubusercontent.com/t0yv0/4ae4d1564d86606182b3a441b86dc3b0/raw/db0adfa1bfc214727bffe7dcd4e04ee40af9a57b/gistfile1.txt

I'll try a few more rounds.
