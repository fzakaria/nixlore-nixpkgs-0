From: "rwyattwalker" <rwyattwalker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elastic-agent
Date: Wed, 11 Feb 2026 14:29:29 +0000
Message-ID: <488750.rc2793612897@nixpkgs.nixlore.dev>
In-Reply-To: <488750.rc2783658336@nixpkgs.nixlore.dev>
References: <488750@nixpkgs.nixlore.dev> <488750.rc2783658336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488750#discussion_r2793612897
X-GitHub-Login: rwyattwalker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elastic-agent/package.nix b/pkgs/by-name/el/elastic-agent/package.nix

Oh I see, I had already made changes and wasn't able to tell what was being pointed at. I removed the direct invocation of autoPatchelf and re-added running the preInstall and postInstall hooks to the install phase.
