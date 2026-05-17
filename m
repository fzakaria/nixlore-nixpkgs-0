From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-drive: init at 2.10.2
Date: Sun, 17 May 2026 20:04:47 +0000
Message-ID: <493395.c4472345938@nixpkgs.nixlore.dev>
In-Reply-To: <493395@nixpkgs.nixlore.dev>
References: <493395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493395#issuecomment-4472345938
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, proton-drive has the hard requirement to be in `/Applications` which works when proton-drive is installed via `environment.systemPackages`. However, this poses additional requirements to the user. I'll open a new PR once this relaxes.

See https://github.com/ProtonDriveApps/mac-drive/pull/2.
