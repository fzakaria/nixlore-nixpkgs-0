From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sof-firmware: 2025.05.1 -> 2025.12.2
Date: Fri, 20 Mar 2026 11:54:16 +0000
Message-ID: <473276.r3981079015@nixpkgs.nixlore.dev>
In-Reply-To: <473276@nixpkgs.nixlore.dev>
References: <473276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473276#pullrequestreview-3981079015
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works fine on my Framework Laptop 13 Intel Core Ultra Series 1 with SOF forced with:

```nix
  boot.extraModprobeConfig = ''
    options snd_intel_dspcfg dsp_driver=3
  '';
```

Reviewed-by: JohnAZoidberg <JohnAZoidberg@users.noreply.github.com>
