From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monado: Allow multiarch builds to work
Date: Sat, 02 May 2026 22:39:31 +0000
Message-ID: <473267.c4364873961@nixpkgs.nixlore.dev>
In-Reply-To: <473267@nixpkgs.nixlore.dev>
References: <473267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473267#issuecomment-4364873961
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you have ideas to hook up the stuff you are building here in some way, then you should definitely include it in this PR. Not only would that make reviews easier for anyone, but would also showcase the actual use case. I remember reading about the use case way back when you opened the PR, but I honestly forgot since then. So to an outsider, this PR is highly technical and doesn't showcase what the changes can be used for.

So from my view there are three options to help move the PR forward:

1. Add documentation about the use case (IMO a description and an example derivation making use of the multi arch build in the PR body should be sufficient)
2. Hook up the multi arch package in the module (i.e. add a i686/x86 openxr runtime manifest in the module?)
3. Provide the derivation in this PR
