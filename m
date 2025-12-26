From: "inschrift-spruch-raum" <inschrift-spruch-raum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nvidia-container-toolkit:The CDI files automatically generated under WSL will mount the files in the wrong place.
Date: Fri, 26 Dec 2025 18:28:56 +0000
Message-ID: <473545.c3693212681@nixpkgs.nixlore.dev>
In-Reply-To: <473545@nixpkgs.nixlore.dev>
References: <473545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473545#issuecomment-3693212681
X-GitHub-Login: inschrift-spruch-raum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, in the `nvidia-container-toolkit.json` I provided, you can see the strange location where they are mounted.
Here is an example
```bash
$ find /usr -name "nvidia-smi" 2>/dev/null
/usr/lib/wsl/drivers/nvtfsi.inf_amd64_22a6b37893eb5589/nvidia-smi
```
