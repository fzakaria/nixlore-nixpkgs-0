From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi-bin: 3.199.0 -> 3.201.0
Date: Wed, 08 Oct 2025 12:29:58 +0000
Message-ID: <449116.c3381290153@nixpkgs.nixlore.dev>
In-Reply-To: <449116@nixpkgs.nixlore.dev>
References: <449116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449116#issuecomment-3381290153
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebuilds are "hydra rebuilds". This package has `hydraPlatforms = [ ]; # Hydra fails with "Output limit exceeded"`. It is no rebuild for hydra. Rebuilds 0 is correct.
