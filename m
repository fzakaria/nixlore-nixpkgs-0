From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Nixpkgs manual browser performance
Date: Thu, 20 Aug 2026 10:32:18 +0000
Message-ID: <495817.c5354698795@nixpkgs.nixlore.dev>
In-Reply-To: <495817@nixpkgs.nixlore.dev>
References: <495817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495817#issuecomment-5354698795
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I know that splitting is the best solution for improving performance, having a somewhat performant single page variant is still be useful. Too often I'm frustrated about useless search functions when searching for something exactly, and having a single page version makes it relatively easy fix (open single pager, CTRL+F, wait while browser tries to not die xD)

An example what I discovered at my work is that [Debian provides good PDF versions](https://www.debian.org/doc/user-manuals) of their documentations, would that be an idea for Nix as well? Good generated PDFs would have several advantages I see:
- users have their familiar annotation, navigation & search tools available
- keeping an offline version available is trivial
- PDF readers are more performant concerning long documents
  - just for comparison, opening the 3600 page long [EXOS command reference](https://documentation.extremenetworks.com/exos_commands_32.1/downloads/EXOS_Command_Reference_32.1.pdf) takes as long as opening the currently smaller [NixOS Manual](https://nixos.org/manual/nixos/stable/) (my Firefox estimated 500 PDF A4 pages)
- printing the manual would be easy & the output would look the same 😁 

(My suggestion assumes that maintaining an additional PDF variant is trivial after the output was configured once.)
