From: "theunpleasantowl" <theunpleasantowl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rpcs3
Date: Tue, 18 Nov 2025 15:21:03 +0000
Message-ID: <462611.c3548150977@nixpkgs.nixlore.dev>
In-Reply-To: <462611@nixpkgs.nixlore.dev>
References: <462611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462611#issuecomment-3548150977
X-GitHub-Login: theunpleasantowl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m not sure I follow; you’re saying you’re not able to reproduce the failed Hydra build I linked above?

In any case, it looks like the issue has been resolved as of Nixpkgs rev. 0ade817efdde79cbc46b624c849027335ebc25c5. 
I’m able to build locally using:
`nix build github:NixOS/nixpkgs/0ade817efdde79cbc46b624c849027335ebc25c5#rpcs3`

And Hydra build [314028936](https://hydra.nixos.org/build/314028936) has completed successfully.

I believe we can close this issue.
