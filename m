From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration-ng: fails when stopping services disconnects the fds
Date: Wed, 19 Nov 2025 15:43:31 +0000
Message-ID: <462179.c3553409162@nixpkgs.nixlore.dev>
In-Reply-To: <462179@nixpkgs.nixlore.dev>
References: <462179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462179#issuecomment-3553409162
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This might break some workflows that rely on being able to pass things to the activation via stdin, but that still seems like a net benefit.

The most common workflow is actually that the system activation needs to respond to `Ctrl+C` and stop if the user press it. So I am not sure if we can do both. Maybe if we introduced a flag like `--run-activation-in-background`, but right now I am against breaking this behavior.
