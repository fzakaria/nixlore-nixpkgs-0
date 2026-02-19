From: "peteonrails" <peteonrails@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxtype,voxtype-{vulkan,onnx}: init at 0.6.3
Date: Thu, 19 Feb 2026 04:02:42 +0000
Message-ID: <491124.c3924566052@nixpkgs.nixlore.dev>
In-Reply-To: <491124@nixpkgs.nixlore.dev>
References: <491124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491124#issuecomment-3924566052
X-GitHub-Login: peteonrails
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! :wave: 

I am the upstream maintainer of voxtype, and I feel like I might be creating more problems than I'm solving for NixOS users. I know very little about packaging and publishing for NixOS. Would y'all be open to a discussion on a strategy going forward for me to not cause you a lot of work when new releases are published? 

By way of example, I've opened a PR to add @DuskyElf  as a code owner on the NixOS packaging files in the voxtype repo (https://github.com/peteonrails/voxtype/pull/226). Would it be useful for you to have collaborator access to the repo so you can help keep the in-repo flake and the nixpkgs package in sync without needing a review from me? 

A couple of notes on the PR:
- The current release is v0.6.2 (this PR targets v0.5.6)
- Since v0.5.6, we added meeting mode, SenseVoice, and several other ONNX engines alongside Parakeet
- The flake now derives its version from Cargo.toml instead of hardcoding it

Happy to help with anything you need for the nixpkgs packaging, and happy to figure out how best to work together.
