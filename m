From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helion: init at 1.1.0.0
Date: Sat, 22 Aug 2026 16:04:19 +0000
Message-ID: <554503.r5000528576@nixpkgs.nixlore.dev>
In-Reply-To: <554503@nixpkgs.nixlore.dev>
References: <554503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554503#pullrequestreview-5000528576
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds and run well on `x86_64-linux`.

I just have one interrogation, it's not obvious to me what `(lib.getLib stdenv.cc.cc)` and `udev` are needed for, are they needed for some of the nuget deps?

And thank you for packaging this! I had this source-port on my radar but never got to package it.
