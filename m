From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] check-meta: init packageType
Date: Thu, 25 Dec 2025 15:10:15 +0000
Message-ID: <459543.c3691527477@nixpkgs.nixlore.dev>
In-Reply-To: <459543@nixpkgs.nixlore.dev>
References: <459543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459543#issuecomment-3691527477
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to support @roberth s point whatever the outcome of this PR is . 
A derivation is a build-level unit, not a distribution-level unit. This should be respected. A derivation is not necessarily a SBOM unit. (Not a 1-to-1 relation)

For example busybox: if you assign only one type to it, that collapses meaningfulness.

If we treat derivations as SBOM Components without offering output level handling that risks overcounting or misrepresenting dependencies in the SBOM world.

What is the difference between an SBOM-component and a nix-package? I think the might have some n-to-m relation not strictly 1-to-1 

(Forgive my wording here I'm not deeply familiar with the correct terminology, and I hope this comment makes sense)
