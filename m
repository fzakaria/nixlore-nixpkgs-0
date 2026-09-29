From: "MaxwellDupre" <MaxwellDupre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Infinidream: init at 0.16.1
Date: Tue, 29 Sep 2026 09:54:34 +0000
Message-ID: <564296.c5887859223@nixpkgs.nixlore.dev>
In-Reply-To: <564296@nixpkgs.nixlore.dev>
References: <564296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564296#issuecomment-5887859223
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I have it working on my machine.
I thought this looks like an upstream problem but there is nothing related in the Infinidream issues or PRs.
So I tried the same on my machine and I get:

Welcome to infinidream!
Enter your invited email address to get started.
It will be saved to ~/.config/infinidream/settings.json for future runs.
Email: test
(Email saved to settings.json)

[2026-Sep-29 10:36:26.098120 - info]: Email saved to settings
No sealed session token found. Would you like us to send a login code to test? (y/N): n

No sealed session or API key found.
Options:
  1. Run interactively to be prompted for your email and log in
  2. Set INFINIDREAM_API_KEY environment variable
  3. Run with --cached to play locally cached videos
CElectricSheep_Linux::Shutdown()
CElectricSheep::Shutdown()
[2026-Sep-29 10:36:44.610837 - info]: Player offline mode set to: true
[2026-Sep-29 10:36:44.611229 - info]: Terminating download thread.
[2026-Sep-29 10:36:44.611392 - info]: Starting Authentication...
[2026-Sep-29 10:36:44.611429 - info]: CPlayer::Shutdown()
[2026-Sep-29 10:36:44.611629 - warning]: No sealed session found
No sealed session token found. Would you like us to send a login code to test? (y/N): [2026-Sep-29 10:36:44.686593 - info]: Shutdown()...
[2026-Sep-29 10:36:44.686747 - info]: WebSocket not connected, skipping goodbye message
Force exiting after shutdown timeout
infinidream > 

As you have not entered a valid email and obtained a key to run this app I don't think this is a 'real' problem.
Just not very good programming by the creator. The creator declares some of the code was created by Claude.
