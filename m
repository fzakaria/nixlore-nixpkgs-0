From: "bornav" <bornav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Headscale: Add a way to specify externalConfig using configPath option
Date: Sat, 22 Aug 2026 07:26:53 +0000
Message-ID: <478692.c5379006829@nixpkgs.nixlore.dev>
In-Reply-To: <478692@nixpkgs.nixlore.dev>
References: <478692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478692#issuecomment-5379006829
X-GitHub-Login: bornav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 so did i, as i migrated to netbird

but rebased and checked if it still works, had to add additional configPath if null checks so it passes assertion but confirmed it working
minimum for it to work is this
```
  services.headscale = {
    enable = true;
    configPath = "/etc/headscale_config.yaml";
  };
```
https://github.com/user-attachments/assets/ae55522b-8ddd-4bac-950c-34d1bf56397a
