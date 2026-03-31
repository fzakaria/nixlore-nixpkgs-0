From: "bddvlpr" <bddvlpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: Failed to start Container Device Interface (CDI) for Nvidia generator
Date: Tue, 31 Mar 2026 07:37:02 +0000
Message-ID: <504939.c4160560260@nixpkgs.nixlore.dev>
In-Reply-To: <504939@nixpkgs.nixlore.dev>
References: <504939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504939#issuecomment-4160560260
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this happen after a restart as well? If an older version of the kernel module is loaded, it might not have reloaded the new one.

That or the latest kernel module needs `v1.19.0` now. See https://github.com/NixOS/nixpkgs/pull/499306.
