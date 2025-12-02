From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babeldoc: init at 0.5.22
Date: Tue, 02 Dec 2025 01:52:09 +0000
Message-ID: <466475.c3599789109@nixpkgs.nixlore.dev>
In-Reply-To: <466475@nixpkgs.nixlore.dev>
References: <466475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466475#issuecomment-3599789109
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Nix build sandbox restricts $HOME access.

We need to add `writableTmpDirAsHomeHook` to the `nativeCheckInputs` to fix the `pytestCheckHook` and `versionCheckHook` failures.
