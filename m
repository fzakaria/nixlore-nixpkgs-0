From: "inschrift-spruch-raum" <inschrift-spruch-raum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nvidia-container-toolkit:The CDI files automatically generated under WSL will mount the files in the wrong place.
Date: Thu, 15 Jan 2026 16:25:39 +0000
Message-ID: <473545.c3755700348@nixpkgs.nixlore.dev>
In-Reply-To: <473545@nixpkgs.nixlore.dev>
References: <473545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473545#issuecomment-3755700348
X-GitHub-Login: inschrift-spruch-raum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After my research, I have determined that the issue is caused by `--disable-hook create-symlinks`. Should we add a switch here, or expose the interface of `cdi-generate` to allow users to adjust the generated parameters?
Or,I could also try to override the parameters directly in systemd.
