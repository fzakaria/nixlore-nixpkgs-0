From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/synapse: add extraArgs option
Date: Tue, 04 Nov 2025 10:31:57 +0000
Message-ID: <455058.c3485189354@nixpkgs.nixlore.dev>
In-Reply-To: <455058@nixpkgs.nixlore.dev>
References: <455058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455058#issuecomment-3485189354
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just realized that we're not in a shell context, so `utils.escapeSystemdExecArgs` is the correct choice here. Fixed accordingly.
