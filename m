From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release-small: add ncdu
Date: Fri, 04 Dec 2026 19:59:31 +0000
Message-ID: <597623.c7422670310@nixpkgs.nixlore.dev>
In-Reply-To: <597623@nixpkgs.nixlore.dev>
References: <597623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597623#issuecomment-7422670310
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't really a good fit for the -small channel (in my opinion). All the other built -small packages are generally essential runtimes/tools to get a working system, or needed for working with NixOS configurations. This is just some utility that shows disk usage. 

It should be fine to pull from the last full unstable rather than small if you do not want to build it. -small is generally used for getting security patches faster, and this isn't really a security-sensitive tool. The fact that it requires building Clang is also not great as it would mean slowing the time to -small being advanced.
