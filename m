From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Sun, 27 Jul 2025 05:31:50 +0000
Message-ID: <428076.c3123983805@nixpkgs.nixlore.dev>
In-Reply-To: <428076@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#issuecomment-3123983805
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So if we see Nix 2.3 simply as a "evaluation reference", discourage 2.3 usage on live systems by piping in a warn, and maybe build without AWS support to make the expression easier to maintain, what's the remaining language features that bumping minver would give us? Is it only path interpolation support?

For now this is an acceptable solution, but long term the Nix language absolutely needs to evolve, and at the very least this requires the ability to add new features to the language. We'll need a long-term plan for checking compatibility once that happens
