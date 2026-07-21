From: "Naraenda" <Naraenda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] baballonia: init at 1.1.0.8
Date: Tue, 21 Jul 2026 08:56:34 +0000
Message-ID: <459868.c5032034790@nixpkgs.nixlore.dev>
In-Reply-To: <459868@nixpkgs.nixlore.dev>
References: <459868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459868#issuecomment-5032034790
X-GitHub-Login: Naraenda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you still need/want baballonia through Nix and not Steam. I have a flake with a more updated version here: https://github.com/Naraenda/nix-vrft/blob/develop/pkgs/baballonia/default.nix. CUDA works, and ROCm kinda works for eye model trainer (there's a huge initial delay because of how MIGraphX works, but it works on my AMD iGPU).

I don't think the entire facetracking stack is mature enough to merge into upstream nixpkgs. Stuff tends to break every other update.

For BSB users I'd actually recommend trying out ETVR. The BSB Next model has much more stable output than the Babble model.
