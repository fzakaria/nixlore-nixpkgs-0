From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsRocm.firefox-unwrapped
Date: Thu, 18 Jun 2026 12:43:59 +0000
Message-ID: <532959.c4742045357@nixpkgs.nixlore.dev>
In-Reply-To: <532959@nixpkgs.nixlore.dev>
References: <532959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532959#issuecomment-4742045357
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The linker was killed per your log excerpt. That points to the builder running out of memory.

I've restarted the build.
