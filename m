From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: 261.3 -> 262
Date: Sat, 26 Sep 2026 08:32:50 +0000
Message-ID: <559244.c5844633468@nixpkgs.nixlore.dev>
In-Reply-To: <559244@nixpkgs.nixlore.dev>
References: <559244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559244#issuecomment-5844633468
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think the only change that really affects `run0` is the following

>UnsetEnvironment= is now applied after environment variable expansion
      of ExecStart= and related command lines.

i don't think that will break something for normal `run0` usage as its probably more in line with what people expect, adding a note for this probably won't hurt though.
