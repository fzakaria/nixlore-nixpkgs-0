From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Fri, 06 Nov 2026 14:02:30 +0000
Message-ID: <550095.c6686641326@nixpkgs.nixlore.dev>
In-Reply-To: <550095@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#issuecomment-6686641326
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Didn't ollama move away from `acceleration`?
> 
> https://github.com/NixOS/nixpkgs/blob/1d060086d60cb76a40cf37109f979d88a5bd6396/nixos/modules/services/misc/ollama.nix#L35-L39

While this PR was in draft, I've actually already completed the models and extraPackages options separately. So I plan to repurpose this PR as the implementation for declarative ComfyUI custom nodes. Given the situation described in https://github.com/NixOS/nixpkgs/issues/553299#issuecomment-5307498028, I don't currently plan to work on acceleration in the near future.
