From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name/README: explicitly suggest version specific override interfaces
Date: Sat, 20 Sep 2025 14:32:04 +0000
Message-ID: <444420.c3315005328@nixpkgs.nixlore.dev>
In-Reply-To: <444420@nixpkgs.nixlore.dev>
References: <444420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444420#issuecomment-3315005328
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After discussing a bit with @emilazy about that `jdk_maptool` example, what resonates more with me for this specific case, if exposing `temurin-bin-21` feels wrong, is adding `withJDK ? temurin-bin-21`. Aka, Emily intends this to be part of the explicitly defined public API, while I understood `jdk_maptool` as still some part of the dependency injection mechanism. Calling it `withJDK` helps me see it as something else, maybe it helps you, too, @rhendric.

Personally, I think both of `temurin-bin-21` directly or `withJDK ? temurin-bin-21` as arguments are fine - and both match the suggestion made in this PR.
