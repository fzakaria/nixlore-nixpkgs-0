From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: add coqWithPackages/coqWithPackages' functions
Date: Fri, 07 Nov 2025 07:27:48 +0000
Message-ID: <444257.c3501102084@nixpkgs.nixlore.dev>
In-Reply-To: <444257@nixpkgs.nixlore.dev>
References: <444257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444257#issuecomment-3501102084
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd love to get this merged! It solves a real issue with the Coq/Rocq Nix packaging, which has become even bigger since the stdlib is a normal package. I haven't reviewed the code yet nor tested this yet (not on a good connection for that).

This could be the opportunity to finally introduce a top-level `rocq-prover` package (which would be defined as `rocqPackages.rocq-core.withPackages (p: [ p.stdlib ])`) (and at the same time, maybe remove the top-level `rocq-core` which seems to be a bit too low-level / unusable by itself to be exposed like this). --> This is just a thought, and not a requirement for merging this PR, of course!
