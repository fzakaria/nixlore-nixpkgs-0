From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: simplify cargo dependency logic
Date: Tue, 13 Oct 2026 09:07:18 +0000
Message-ID: <573282.c6142168705@nixpkgs.nixlore.dev>
In-Reply-To: <573282@nixpkgs.nixlore.dev>
References: <573282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573282#issuecomment-6142168705
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, you can check the FOD of a ruby package still works by doing
`nix-build -A gitlab.rubyEnv.gems.<name>.cargoDeps.vendorStaging --check`
