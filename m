From: "werner291" <werner291@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: give Prism stable java paths
Date: Sun, 25 Oct 2026 15:26:42 +0000
Message-ID: <578739.c6399503429@nixpkgs.nixlore.dev>
In-Reply-To: <578739@nixpkgs.nixlore.dev>
References: <578739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578739#issuecomment-6399503429
X-GitHub-Login: werner291
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! The use-case I have in mind is people running `nix run nixpkgs#prismlauncher`, in which case a NixOS module doesn't work. The annoying thing here that I'm working around is that Prism saves these paths to a file at all - I'm fighting one file write with another file write. It solves the user confusion at being stuck with expired nix store paths, but indeed it's somewhat inelegant.

Would you rather fix this in Prism, e.g. by not saving Javas from `PRISMLAUNCHER_JAVA_PATHS` as fixed paths? I'm happy to write that. Otherwise, would you take this as a stopgap?
