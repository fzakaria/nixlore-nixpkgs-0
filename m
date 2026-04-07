From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Tue, 07 Apr 2026 22:11:13 +0000
Message-ID: <500971.c4202502868@nixpkgs.nixlore.dev>
In-Reply-To: <500971@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#issuecomment-4202502868
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tfc I can't deny I'm partially motivated by spite, but I want this to be `lib.sources` then (which uses relative paths; `lib.sources.sourceFilesBySuffices` or `lib.sources.sourceByRegex`), so far as the github action isn't reverted.
