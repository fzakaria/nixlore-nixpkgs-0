From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfait: init at 1.2.1
Date: Tue, 10 Nov 2026 01:47:44 +0000
Message-ID: <481455.r5835539398@nixpkgs.nixlore.dev>
In-Reply-To: <481455@nixpkgs.nixlore.dev>
References: <481455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481455#pullrequestreview-5835539398
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This no longer builds on master due to the following PR being merged:
- https://github.com/NixOS/nixpkgs/pull/537108

In addition to the prior comments, please:
- Add `pkg-config` to `nativeBuildInputs`.
- Add `aws-lc`, `oniguruma`  and `zstd` to `buildInputs`.
