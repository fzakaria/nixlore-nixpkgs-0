From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/resolved: resurrect extraConfig as a deprecated option
Date: Tue, 20 Jan 2026 22:00:52 +0000
Message-ID: <481484.c3775149459@nixpkgs.nixlore.dev>
In-Reply-To: <481484@nixpkgs.nixlore.dev>
References: <481484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481484#issuecomment-3775149459
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Don't you need to do `settings = mkForce { }` to make sure sections are not duplicated?

Sorry I'm not following. How does that apply to this PR?

> So we keep `extraConfig` around for compat until after the 26.05 stable release, I suppose.

Yes, ideally, we'd have a release period where **both** settings and extraConfig are accepted in **both** unstable and stable.
