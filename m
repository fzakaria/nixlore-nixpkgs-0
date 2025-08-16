From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where should DLLs be installed?
Date: Sat, 16 Aug 2025 00:24:10 +0000
Message-ID: <431820.c3193058567@nixpkgs.nixlore.dev>
In-Reply-To: <431820@nixpkgs.nixlore.dev>
References: <431820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431820#issuecomment-3193058567
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, stub libraries are mandatory.

I vaguely remember that one option was for the downstream build to autogenerate them from a DLL, does it not work?

> Delphi is a native language that has the ability to import symbols from dlls without import libraries.

And we even have Free Pascal Compiler in Nixpkgs that follows Delphi's example on that.
