From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd: systemd-tmpfiles symlink-redirected arbitrary file overwrite via a chase_safe root-to-unprivileged ownership transition bypass
Date: Thu, 23 Jul 2026 20:38:35 +0000
Message-ID: <544974.c5063185224@nixpkgs.nixlore.dev>
In-Reply-To: <544974@nixpkgs.nixlore.dev>
References: <544974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544974#issuecomment-5063185224
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disagree. systemd-tmpfiles putting something in a user directory doesn't seem outlandish to me. This is how we set up required files for a bunch of services. This is a relatively trivial system-wide DOS from a single compromised service, if i understand correctly.
