From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin-lsp: init at 262.4739.0
Date: Mon, 09 Nov 2026 20:05:50 +0000
Message-ID: <514623.c6750146820@nixpkgs.nixlore.dev>
In-Reply-To: <514623@nixpkgs.nixlore.dev>
References: <514623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514623#issuecomment-6750146820
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> right now old versions of kotlin-lsp flat out refuse to start if there is a new release.

Is that something that could be patched? i.e. is in the open parts?

If not, we'll have to convince upstream to not do that or add a way to switch it off for distros which usually have their own policies distinct from "upstream dictates what version of their software I'm allowed to run" 🤡️.

Failing that, there is the possibility of simply keeping it up-to-date. It's suboptimal of course but there is precedent for this and we still have the benefit of integration here.

I'd personally like to see an update script to ensure timely delivery in this case.
