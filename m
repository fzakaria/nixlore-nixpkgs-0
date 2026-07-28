From: "CameronCandau" <CameronCandau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.8.0
Date: Tue, 28 Jul 2026 08:39:28 +0000
Message-ID: <530138.c5101873907@nixpkgs.nixlore.dev>
In-Reply-To: <530138@nixpkgs.nixlore.dev>
References: <530138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530138#issuecomment-5101873907
X-GitHub-Login: CameronCandau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the meantime please update the pr body and title to state the correct version. You also might want to consider updating the cli to version 0.6.0 even.

Great! I've updated the PR body and title, thanks for the reminder.

I also bumped to 0.6.0. Proton essentially replaced the environment variable `PROTON_DRIVE_UNSAFE_SECRETS=1` with `PROTON_DRIVE_CREDENTIALS_STORE=unsafe_file` as of https://github.com/ProtonDriveApps/sdk/commit/32f474704a408680d532dc54da8231b2bfef543e. After updating installCheckPhase with this, 0.6.0 builds and runs successfully for me again.
