From: "mlyxshi" <mlyxshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix-unwrapped: init at 25.07.1
Date: Thu, 05 Mar 2026 22:53:16 +0000
Message-ID: <496253.c4008320148@nixpkgs.nixlore.dev>
In-Reply-To: <496253@nixpkgs.nixlore.dev>
References: <496253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496253#issuecomment-4008320148
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would think heavily about how the API of this wrapper should be shaped.
> 
> Should it be something like:
> 
> `helix-unwrapped.withGrammars (g: [ g.sql g.rust ])` or what?

Thanks for the feedback. If the `helix.override { grammars = [ "nix" "bash" ]; }` approach is not desirable, **feel free to leave a comment** and I will remove that part and keep this PR focused on initializing `helix-unwrapped`.  The override API/design can be implemented in a follow-up PR.
