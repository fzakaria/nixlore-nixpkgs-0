From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nvidia: `nova_core` can cause boot loop
Date: Tue, 23 Dec 2025 15:26:28 +0000
Message-ID: <473350.c3687035954@nixpkgs.nixlore.dev>
In-Reply-To: <473350@nixpkgs.nixlore.dev>
References: <473350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473350#issuecomment-3687035954
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case, it doesn't cause a boot loop per say but actually cause my second screen to be unusable (and maybe some other graphics problem like a GPU device or a module to be be unavailable _but since my second screen was not working I didn't dive in more_)

It started to happen since 25.11.20251220.b3aad46 (kernel 6.18.2), and didn't happened in 25.11.20251213.28bb483 (kernel 6.18.1) before

`boot.blacklistedKernelModules = [ "nova_core" ]` also fixed it for me

See #473566 for details
