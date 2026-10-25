From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: give Prism stable java paths
Date: Sun, 25 Oct 2026 14:42:28 +0000
Message-ID: <578739.r5643710371@nixpkgs.nixlore.dev>
In-Reply-To: <578739@nixpkgs.nixlore.dev>
References: <578739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578739#pullrequestreview-5643710371
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why use a script in the wrapper for this? I feel like this use case only really exists on NixOS anyway, so maybe this should just be a NixOS module that sets up a special path in `/etc` or even `/var/lib`.
