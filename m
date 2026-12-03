From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] contract: fileSecrets
Date: Thu, 03 Dec 2026 17:09:16 +0000
Message-ID: <569488.rc4788410254@nixpkgs.nixlore.dev>
In-Reply-To: <569488.patch.7a689b65a86a@nixpkgs.nixlore.dev>
References: <569488@nixpkgs.nixlore.dev> <569488.patch.7a689b65a86a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569488#discussion_r4788410254
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/contracts.md b/nixos/doc/manual/development/contracts.md
> @@ -0,0 +1,112 @@
> [...]
> +    );
> +  };
> +}
> +```
> +
> +## Connect a consumer to a provider {#contracts-connect}
> +
> +The user connects each consumer option to a provider entry.

You use "the user" a couple of times here, and I *think* you refer to the expression author. I'm more than a bit concerned this won't be obvious to most readers. For most people one may think "the user" would be the user of the system you're configuring. For most NixOS users this is the same person, but this is not generally true.

What you could do is address the reader directly, because you're instructing them to write the expression in the way you lay out. Then there's no ambiguity. Just use imperative (generally good because fewer characters and no fluff).
