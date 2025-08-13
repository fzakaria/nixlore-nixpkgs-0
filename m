From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] installShellFiles: Allow installManPage to take a piped input
Date: Wed, 13 Aug 2025 19:52:53 +0000
Message-ID: <428382.c3185444327@nixpkgs.nixlore.dev>
In-Reply-To: <428382@nixpkgs.nixlore.dev>
References: <428382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428382#issuecomment-3185444327
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've come across some programs that output the manpages via stdin, so this is just a QOL thing, and brings it in line with the completion installer.

Can see some with `rg '>.*\.1$'`
