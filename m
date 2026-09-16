From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut2004: init at OldUnreal patch 3374-preview-23
Date: Wed, 16 Sep 2026 14:37:55 +0000
Message-ID: <519077.r5224104548@nixpkgs.nixlore.dev>
In-Reply-To: <519077@nixpkgs.nixlore.dev>
References: <519077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519077#pullrequestreview-5224104548
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works well and is equivalent to running the installer outside the sandbox. Only thing I would change is to provide the final derivation under `ut2004` and to either use or just drop `package.nix`, see my comment.

Reviewed-by: FlorianFranzen <FlorianFranzen@users.noreply.github.com>
