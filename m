From: "rajil" <rajil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: livekit: Support for turn_server credentials
Date: Thu, 15 Jan 2026 00:45:50 +0000
Message-ID: <480214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480214
X-GitHub-Login: rajil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Livekit allows the setup of turn_servers as defined [here](https://github.com/livekit/livekit/blob/541a7d6c5bc20078ef664f068757511d654a356c/config-sample.yaml#L85). Unfortunately, there is no way to specify it using a file. This makes it impossible to use Sops to store the TURN secret.

However livekit does allow the config to be specified using the environment variable LIVEKIT_CONFIG, https://docs.livekit.io/transport/self-hosting/deployment/#configuration
I am wondering whether it is possible to update the package to use this way of passing the config.

@mgdelacroix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/480214
