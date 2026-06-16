From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libraop: 0-unstable-2026-02-20 -> 0-unstable-2026-03-23
Date: Tue, 16 Jun 2026 16:57:11 +0000
Message-ID: <532361.c4721241454@nixpkgs.nixlore.dev>
In-Reply-To: <532361@nixpkgs.nixlore.dev>
References: <532361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532361#issuecomment-4721241454
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 glad you saw this, was about to tag you.

I'm getting a runtime libraop crash upon initiating music with mass 2.8.7 + the current nixos-unstable libraop; this update fixes it. cliairplay continues to work.

As you've noted above I'm unable to tell for sure what binary mass 2.8.7 is vendoring (see also: <https://github.com/orgs/music-assistant/discussions/5672>) because the libraop artifacts have expired.

(I've separately vibe-coded a repo that will hopefully make this process easier going forward -- basically just clones all mass releases and hashes the binaries, downloads all the artifacts from CI builds from the upstream sources while they are available and hashes them, then does a join and should give us the source commit -- unable to see if it works 100% yet because mass is still using a vendored libraop that is too old for the artifacts to be available.)
