From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Feature Request: NixOS test `testScript` in a separate file
Date: Mon, 20 Jul 2026 09:11:36 +0000
Message-ID: <537565.c5020575816@nixpkgs.nixlore.dev>
In-Reply-To: <537565@nixpkgs.nixlore.dev>
References: <537565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537565#issuecomment-5020575816
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is already possible with `builtins.readFile`:
> 
>   testScript = builtins.readFile ./test.py;

That's not the same thing. If I pull out a test script into a file, it's not a complete Python script. There would at the very least be missing imports which would be necessary for an IDE, linters, formatters, etc. to understand what's going on.
