From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckstation: revert removal and update to latest version
Date: Fri, 03 Oct 2025 12:46:37 +0000
Message-ID: <444821.c3365556298@nixpkgs.nixlore.dev>
In-Reply-To: <444821@nixpkgs.nixlore.dev>
References: <444821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444821#issuecomment-3365556298
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As much as I’d like to see DuckStation available in nixpkgs, I’m concerned that CC-BY-NC-ND is a poor fit for our usual workflows. The ND clause in particular conflicts with common practices like patching, wrapping, and even distributing compiled outputs, while the NC clause creates uncertainty for many users. Marking the package as unfree or disabling Hydra doesn’t really address those underlying issues imho.

My suggestion would be to keep this out of nixpkgs proper and instead maintain it as an external flake or overlay where users can opt in knowingly. If there’s strong interest in merging, I think it would need to be very minimal (no patches, local builds only).

Looking forward to hearing what others think on the matter.
