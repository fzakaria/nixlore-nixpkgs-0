From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vmas: init at 1.5.2
Date: Sun, 09 Nov 2025 15:46:54 +0000
Message-ID: <460080.rc2508130552@nixpkgs.nixlore.dev>
In-Reply-To: <460080.rc2508126875@nixpkgs.nixlore.dev>
References: <460080@nixpkgs.nixlore.dev> <460080.rc2508126875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460080#discussion_r2508130552
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vmas/default.nix b/pkgs/development/python-modules/vmas/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +  ++ optional-dependencies.gymnasium;
> +
> +  pythonImportsCheck = [ "vmas" ];
> +
> +  meta = {
> +    description = "A vectorized differentiable simulator designed for efficient Multi-Agent Reinforcement Learning benchmarking";
> +    homepage = "https://github.com/proroklab/VectorizedMultiAgentSimulator";
> +    license = lib.licenses.mit;

don't hurry to edit, let's wait for proroklab/VectorizedMultiAgentSimulator#169 resolution, copyleft and copyright are completely incompatible
(and "Unresolve" this convo)
