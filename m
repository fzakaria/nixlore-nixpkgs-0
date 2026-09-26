From: "CrimsonFez" <CrimsonFez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hddfancontrol: dynamically build list of drives is broken
Date: Sat, 26 Sep 2026 22:31:57 +0000
Message-ID: <565714.c5850480761@nixpkgs.nixlore.dev>
In-Reply-To: <565714@nixpkgs.nixlore.dev>
References: <565714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565714#issuecomment-5850480761
X-GitHub-Login: CrimsonFez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to use ata, not scsi, but it appears that works for hddfancontrol, but when making the hddtemp-start script it passes in `ata` as the drive, which doesn't exist. The service doesn't error though, which confuses me since if I run hddtemp directly it does error.
