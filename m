From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/polkit: remove pkexec setuid wrapper
Date: Sat, 31 Jan 2026 20:51:16 +0000
Message-ID: <485657.c3829312241@nixpkgs.nixlore.dev>
In-Reply-To: <485657@nixpkgs.nixlore.dev>
References: <485657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485657#issuecomment-3829312241
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is that actually accurate though? At least `polkit-agent-helper-1` doesn't need to be suid since it now has a socket service, and the nixos wrapper for it was already removed. And i do question why `pkexec` should be default-included on nixos. Even if pkexec itself needs to be suid, do we *really* want it default-enabled?
