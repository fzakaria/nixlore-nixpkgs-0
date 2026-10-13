From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatgpt: isolate launcher utilities from application PATH
Date: Tue, 13 Oct 2026 17:03:24 +0000
Message-ID: <573644.c6150863554@nixpkgs.nixlore.dev>
In-Reply-To: <573644@nixpkgs.nixlore.dev>
References: <573644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573644#issuecomment-6150863554
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the effort, but I don't really see a concrete problem this PR solves.

Using nix-provided `coreutils` in the launcher is intentional and perfectly fine. I don't think the extra complexity here is justified just to change `PATH` precedence. If there's a good reason to prefer the user's coreutils, that can be discussed in #573415 instead.

Also, since this is AI-assisted, please keep in mind that ***being the responsible human in the loop*** means evaluating whether a change is actually **worth** making before opening a PR, not just whether it can be implemented and tested.

I'm going to close this one.
