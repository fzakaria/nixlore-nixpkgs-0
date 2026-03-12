From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lemonade-ai: init at 10.8.1, nixos/lemonade-ai: init
Date: Thu, 12 Mar 2026 16:32:32 +0000
Message-ID: <498314.c4048172747@nixpkgs.nixlore.dev>
In-Reply-To: <498314@nixpkgs.nixlore.dev>
References: <498314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498314#issuecomment-4048172747
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand correctly, then having FastFlowLM (FLM) [^1] would add Ryzen AI NPU support to Lemonade if environment variable `LEMONADE_FLM_LINUX_BETA=1` was set [^2].  Would be nice if your module included flags to enable that.  (There is also https://github.com/robcohen/nix-amd-npu with NPU-related pieces.)

[^1]: https://github.com/NixOS/nixpkgs/pull/494907
[^2]: https://github.com/lemonade-sdk/lemonade/pull/1244
