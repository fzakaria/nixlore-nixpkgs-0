From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/llama-cpp: support model presets
Date: Fri, 06 Feb 2026 16:06:58 +0000
Message-ID: <487436.c3861232667@nixpkgs.nixlore.dev>
In-Reply-To: <487436@nixpkgs.nixlore.dev>
References: <487436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487436#issuecomment-3861232667
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto I agree, but i think in the case of models-presets it makes it more convenient as you don't have to deal with `pkgs.writeText "llama-models.ini" (lib.generators.toINI { } cfg.modelsPreset)` and can just define it. It's anyway optional now as are the other two model options.
