From: "inschrift-spruch-raum" <inschrift-spruch-raum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nvidia-container-toolkit:The CDI files automatically generated under WSL will mount the files in the wrong place.
Date: Sat, 27 Dec 2025 08:38:24 +0000
Message-ID: <473545.c3693835412@nixpkgs.nixlore.dev>
In-Reply-To: <473545@nixpkgs.nixlore.dev>
References: <473545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473545#issuecomment-3693835412
X-GitHub-Login: inschrift-spruch-raum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your reply. However, we generally cannot enable this setting because
```
$ sudo docker run --rm --device nvidia.com/gpu=all ubuntu nvidia-smi -L
Failed to initialize NVML: Unknown Error
```
