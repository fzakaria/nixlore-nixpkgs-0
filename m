From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-prefetch-git: cannot fetch branch when using `--deepClone`
Date: Mon, 22 Dec 2025 16:41:57 +0000
Message-ID: <473332.c3682869808@nixpkgs.nixlore.dev>
In-Reply-To: <473332@nixpkgs.nixlore.dev>
References: <473332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473332#issuecomment-3682869808
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you confirm if this issue is related to `deepClone`? IIUC, it would only be triggered if `--rev` is given a reference instead of a revision.
