From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where should DLLs be installed?
Date: Tue, 19 Aug 2025 20:45:42 +0000
Message-ID: <431820.c3202170254@nixpkgs.nixlore.dev>
In-Reply-To: <431820@nixpkgs.nixlore.dev>
References: <431820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431820#issuecomment-3202170254
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Presumably people who asked on StackOverflow how to do DLL → LIB conversion with C++ toolchains used the answers somewhere. This doesn't seem to require any exotic _tools_, just specific invocations, apparently.

I think getting mass-dependency-replacement stable enough anywhere is long term enough that there will be time to switch things around. 

Unless you need to go patch the DLL output path in every last package used on Windows. But in that latter case, maybe it is better to split Windows versions into separate expressions until you can convincingly argue that the chosen approach scales and there are resources for reasonable enough support to make single-platform fixes invasively.
