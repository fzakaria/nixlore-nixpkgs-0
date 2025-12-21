From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Contracts RFC 189
Date: Sun, 21 Dec 2025 11:30:20 +0000
Message-ID: <432529.c3678711025@nixpkgs.nixlore.dev>
In-Reply-To: <432529@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529#issuecomment-3678711025
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

by the way, while maybe getting reviews has gotten harder in general, once we're comfortable settling for our answers to general technical questions (e.g. [bulk configuring](https://github.com/NixOS/nixpkgs/pull/432529#issuecomment-3678188520), [cross-node use](https://github.com/ibizaman/selfhostblocks/issues/541), [common denominator questions](https://discourse.nixos.org/t/pre-rfc-decouple-services-using-structured-typing/58257/31), [contract interactions/hierarchies](https://github.com/ibizaman/selfhostblocks/issues/467#issuecomment-2955076756)), we could split the PR up into individual contracts (with their corresponding providers/consumers/testing) - hopefully that would help reduce the cognitive load on reviewers so we could explicitly invite those with more experience in such specific fields to help with feedback on the UX of individual contracts.

> A working mechanism that I'm using in my project is based on functions that create option types.
> 
> * The base function from which a consumer and provider is create is [here](https://github.com/ibizaman/selfhostblocks/blob/main/modules/contracts/default.nix).
> 
> * It is used in the backup contract [here](https://github.com/ibizaman/selfhostblocks/blob/main/modules/contracts/backup.nix).

could you maybe comment a bit on design considerations in how you designed the interface at selfhostblocks vis-a-vis the implementation in this PR so far, so we understand better the direction you would prefer here?
