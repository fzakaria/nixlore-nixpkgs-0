From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] vimPlugins: strictly enforce only overrides in `overrides.nix`
Date: Sun, 31 Aug 2025 13:49:20 +0000
Message-ID: <438906.c3240159703@nixpkgs.nixlore.dev>
In-Reply-To: <438906@nixpkgs.nixlore.dev>
References: <438906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438906#issuecomment-3240159703
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As the eval CI ignores `vimPlugins`,

Why is that btw? Are they not built on hydra and why?

---

I'm not sure whether the semantics are better than before. Could there be a scenario where you'd like to have the same package available as two attributes with some overrides applied? Maybe a different version or something else.

In this case, it's not unthinkable to add a new attribute via override. Now, I don't know whether that hypothetical scenario is something you'd like to deal with differently and still keep out of overrides.nix.
