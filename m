From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.mkTmuxPlugin: enable strictDeps
Date: Tue, 27 Jan 2026 18:45:31 +0000
Message-ID: <484230.c3806882116@nixpkgs.nixlore.dev>
In-Reply-To: <484230@nixpkgs.nixlore.dev>
References: <484230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484230#issuecomment-3806882116
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would be surprised if different archs make a difference since I think most of these are shell scripts. But, I'm building on aarch64-linux and x86_64-linux to confirm.

I use a subset of these plugins, so over the weekend I'll start depending on this branch overlaid on top of master for them. Maybe that will help.

Other that that--conceptually master is the most "unstable" branch of nixpkgs right? So maybe breakages here are more okay? I'm not sure, but it feels like a step in the right direction...

Also, if some plugins are broken, I wonder if an overlay with overrideAttrs is easy to do to unset strictDeps?
