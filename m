From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove optional builtins prefixes from prelude functions
Date: Fri, 19 Sep 2025 23:46:28 +0000
Message-ID: <444432.c3314213501@nixpkgs.nixlore.dev>
In-Reply-To: <444432@nixpkgs.nixlore.dev>
References: <444432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444432#issuecomment-3314213501
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trueNAHO I would like to merge these changes as follows:

1. PR for `doc`
2. PR for `lib`
3. PR for `pkgs`
4. PR for `nixos` (and I don't want to merge that one 🫣)
5. PR for everything else

As this patch was tool-generated (thank you for that!) I think this will be easy.

My rationale is that each of these has a different risk profile and audience that might care. I feel on solid ground with understanding the impact in the first three, but much less so in the last.
