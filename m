From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Tue, 04 Nov 2025 14:23:08 +0000
Message-ID: <432957.c3486259665@nixpkgs.nixlore.dev>
In-Reply-To: <432957@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#issuecomment-3486259665
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why did the eval tests turn red? I only updated the release note.

Update: The error is caused by a package `ronin` having `meta.identifiers`, which is unrelated to this PR.
