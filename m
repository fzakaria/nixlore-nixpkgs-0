From: "Kruziikrel13" <Kruziikrel13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antec-flux-pro-display: init at 1.0
Date: Thu, 23 Oct 2025 04:33:43 +0000
Message-ID: <454768.c3435032764@nixpkgs.nixlore.dev>
In-Reply-To: <454768@nixpkgs.nixlore.dev>
References: <454768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454768#issuecomment-3435032764
X-GitHub-Login: Kruziikrel13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works when it's executed as a systemd service. Worth adding a nixos module for it as well?

```nix
hardware.antec-display = {
  enable = true;
  cpu-device = "";
  cpu-temp-type = "";
  gpu-device = "";
  gpu-temp-type = "";
};
```
