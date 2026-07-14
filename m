From: "RafaelKr" <RafaelKr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Tue, 14 Jul 2026 16:20:46 +0000
Message-ID: <490985.c4971467425@nixpkgs.nixlore.dev>
In-Reply-To: <490985@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#issuecomment-4971467425
X-GitHub-Login: RafaelKr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand that concern, but this isn't blindly generated LLM garbage (slop). I put a lot of thought into it myself and I manually checked every line of code.

Most of it diffs cleanly against the original PR code or even is the original code just repositioned in the config tree to make it work with the `attrTag` pattern. You might like to skim through the [diff against this PR](https://github.com/RafaelKr/nixpkgs/compare/d46ba0e4acb8901b5bb8b738d8b5263c9da97c28...traefik-install-routing-attrtag) and if you're still not convinced then I'll apologize to have stolen your time.
