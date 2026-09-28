From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Infinidream: init at 0.16.1
Date: Mon, 28 Sep 2026 21:37:41 +0000
Message-ID: <564296.c5879215948@nixpkgs.nixlore.dev>
In-Reply-To: <564296@nixpkgs.nixlore.dev>
References: <564296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564296#issuecomment-5879215948
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The derivation itself seems fine. I got a segfault when testing first setup though:
```
Welcome to infinidream!
Enter your invited email address to get started.
It will be saved to ~/.config/infinidream/settings.json for future runs.
Email: test
(Email saved to settings.json)

[2026-Sep-28 15:36:38.639487 - info]: Email saved to settings
No sealed session token found. Would you like us to send a login code to test? (y/N): n

No sealed session or API key found.
Options:
  1. Run interactively to be prompted for your email and log in
  2. Set INFINIDREAM_API_KEY environment variable
  3. Run with --cached to play locally cached videos
CElectricSheep_Linux::Shutdown()
CElectricSheep::Shutdown()
[2026-Sep-28 15:36:41.395596 - info]: Player offline mode set to: true
[2026-Sep-28 15:36:41.395790 - info]: Terminating download thread.
[2026-Sep-28 15:36:41.395814 - info]: CPlayer::Shutdown()
[2026-Sep-28 15:36:41.396000 - info]: Starting Authentication...
[2026-Sep-28 15:36:41.396097 - warning]: No sealed session found
No sealed session token found. Would you like us to send a login code to test? (y/N): Segmentation fault         (core dumped) results/infinidream-x86_64-linux/bin/infinidream
```
Does the app work for actual authorized users?
