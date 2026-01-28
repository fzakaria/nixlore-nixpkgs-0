From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] by-name-overlay: enable `structuredAttrs`, `strictDeps` and `parallelBuilding` for some directories
Date: Wed, 28 Jan 2026 21:23:22 +0000
Message-ID: <483445.c3814005404@nixpkgs.nixlore.dev>
In-Reply-To: <483445@nixpkgs.nixlore.dev>
References: <483445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483445#issuecomment-3814005404
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> good news that there < 2000 packages to be migrated to by-name left

Great. Let's get that to a spot where we can set it down.

> I think its a nice way to do that in overlay instead of every derivation.

It's too arbitrary. Why would one package have one set of rules and the other not, just because of its name?! We need to enforce the *real* rule, which is that we want to make strictDep = true the default, and we do it by "[ratcheting](https://qntm.org/ratchet)" packages forward. This isn't the way.
