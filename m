From: "thejesh23" <thejesh23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/influxdb2: assertion message names non-existent option
Date: Sat, 07 Nov 2026 21:11:30 +0000
Message-ID: <584692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584692
X-GitHub-Login: thejesh23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Setting `bolt-path` or `engine-path` in `services.influxdb2.settings` fails with a message about `services.influxdb2.config`, which doesn't exist. The option is `services.influxdb2.settings`.

### Steps to reproduce

1. `services.influxdb2.enable = true; services.influxdb2.settings.bolt-path = "/tmp/x";`
2. Evaluate the configuration.

### Expected behaviour

The message names `services.influxdb2.settings`.

### Notify maintainers

@NickCao @oddlama

### Additional context

Found by reading the module on master (3da79ecf); not reproduced on a NixOS host. Investigated with AI assistance (Claude Code, claude-opus-5-5) and reviewed by me.

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a duplicate of an existing issue.
- [x] I assert that I have read the NixOS Code of Conduct and agree to abide by it.
- [x] I assert that I have read the automation/AI policy and that this issue report complies with it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/584692
