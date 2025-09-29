From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: barrier: unmaintained, alternative suggested by upstream, build fails
Date: Mon, 29 Sep 2025 17:07:16 +0000
Message-ID: <447239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447239
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

barrier is unmaintained and suggests moving to input-leap

> WARNING
> Barrier is no longer maintained and no longer receives improvements and _security fixes_. The primary developers have moved to the [InputLeap project](https://github.com/input-leap/input-leap). The newest release of InputLeap is [3.0.2](https://github.com/input-leap/input-leap/releases/tag/v3.0.2)

barrier has started failing to build in staging-next as it's incompatible with CMake 4.

Should we drop barrier in favor of input-leap, or keep it around for now and patch it for CMake 4 compat?

barrier being unmaintained was noted earlier in #194432, at the time input-leap had not yet had a stable release. input-leap now has stable releases and has been in nixpkgs since 2023.

Tagging maintainers: @phryneas, input-leap maintainers @kovirobi @twey @shymega since you may have thoughts on whether input-leap is safe to push people to/migration strategies.

See also: CMake 4 tracking issue #445447

---
GitHub: https://github.com/NixOS/nixpkgs/issues/447239
