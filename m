From: "richiejp" <richiejp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/voxinput: init at 1.0.0
Date: Thu, 19 Feb 2026 08:47:37 +0000
Message-ID: <475019.c3925680081@nixpkgs.nixlore.dev>
In-Reply-To: <475019@nixpkgs.nixlore.dev>
References: <475019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475019#issuecomment-3925680081
X-GitHub-Login: richiejp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've been looking for such a solution for a while so this is good news. Trying to make this work and realized that the service failed to start because the port 8080 was already in use here. Would be nice to be able to pass a different port like many services do. Also I wonder if you wouldn't prefer (or complementarily) exposing this module via the flake ? this way it can evolve without nixpkgs involvement (but make it harder to setup for the casual user).

What service? VoxInput makes a PID file in /run and uses signals. LocalAI listens on 8080, but that's a separate matter. Also there is a flake.
