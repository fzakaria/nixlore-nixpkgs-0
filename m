From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/beszel: allow S.M.A.R.T monitoring
Date: Sat, 15 Nov 2025 16:06:37 +0000
Message-ID: <460730.c3536626764@nixpkgs.nixlore.dev>
In-Reply-To: <460730@nixpkgs.nixlore.dev>
References: <460730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460730#issuecomment-3536626764
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stole it at : 
```
nixos/modules/services/monitoring/prometheus/exporters/smartctl.nix
67:      PrivateDevices = lib.mkForce false;
```

But yes, I agree that just using mkDefault should be enough.
