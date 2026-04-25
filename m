From: "svistoi" <svistoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scrutiny-collector: 0.9.0 -> 0.9.1
Date: Sat, 25 Apr 2026 19:49:51 +0000
Message-ID: <513352.r4176052864@nixpkgs.nixlore.dev>
In-Reply-To: <513352@nixpkgs.nixlore.dev>
References: <513352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513352#pullrequestreview-4176052864
X-GitHub-Login: svistoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The changelog mentions collector fix, so I think the web portion doesn't strictly need a bump.

runs
```
nix build github:r-ryantm/nixpkgs/91f94540455cda97a776646ba250d163f6977250#scrutiny-collector

result/bin/scrutiny-collector-metrics --version
2026/04/25 09:33:16 No configuration file found at /opt/scrutiny/config/collector.yaml. Using Defaults.
scrutiny-collector-metrics version 0.9.1
```

Deployed and `systemctl start scrutiny-collector.service` worked

Reviewed-by: svistoi <svistoi@users.noreply.github.com>
