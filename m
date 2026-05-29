From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/forgejo.runner: initialize module
Date: Fri, 29 May 2026 15:10:24 +0000
Message-ID: <496325.c4576729339@nixpkgs.nixlore.dev>
In-Reply-To: <496325@nixpkgs.nixlore.dev>
References: <496325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496325#issuecomment-4576729339
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR supports both registration token (yes, deprecated) and the newer pre-registered `settings.server.connections` capability. I'd call the newer method "static runner token" while the former allows for dynamic registration.

Upstream does not have a timeline for removal of registration token, but it won't be while v15 LTS is supported.
