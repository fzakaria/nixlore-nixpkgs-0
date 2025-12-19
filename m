From: "Lixivial" <Lixivial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple-sdk: drop `FamilyDisplayName`
Date: Fri, 19 Dec 2025 16:15:13 +0000
Message-ID: <465669.c3675644658@nixpkgs.nixlore.dev>
In-Reply-To: <465669@nixpkgs.nixlore.dev>
References: <465669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465669#issuecomment-3675644658
X-GitHub-Login: Lixivial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking in on this, is there an ETA on this fix? Similar to [this comment](https://github.com/NixOS/nixpkgs/issues/376958#issuecomment-3586545389) and [this issue](https://github.com/IlanCosman/tide/issues/611), it makes a fully `nix-direnv`'d shell almost impossible to use on macOS unless we `unset DEVELOPER_DIR` as it spams this message after every shell interaction.
