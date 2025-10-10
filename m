From: "iniw" <iniw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-bin: support darwin platforms
Date: Fri, 10 Oct 2025 16:07:35 +0000
Message-ID: <449760.c3390969471@nixpkgs.nixlore.dev>
In-Reply-To: <449760@nixpkgs.nixlore.dev>
References: <449760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449760#issuecomment-3390969471
X-GitHub-Login: iniw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I may be doing something wrong, when I try to `nix-review pr` this, the build seems to succeed, but I do not get a 'result' folder, nor do I get a report.md file that contains anything sensible.
> 
> Do I need to do anything special to get this to build?

Maybe because `gtk3` is currently broken on clang so you need to apply [this](https://github.com/NixOS/nixpkgs/pull/449689) patch to get it to build.

Don't know tho, not familiar with nixpkgs' review tools
