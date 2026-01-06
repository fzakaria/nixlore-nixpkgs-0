From: "no-ej" <no-ej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yt-dlp needs PO Token Provider
Date: Tue, 06 Jan 2026 02:50:00 +0000
Message-ID: <477344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477344
X-GitHub-Login: no-ej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[BgUtils POT Provider](https://github.com/Brainicism/bgutil-ytdlp-pot-provider) is needed to avoid error 429 when getting subtitles. It is already packaged in NixOS as `python313Packages.bgutil-ytdlp-pot-provider` and `python312Packages.bgutil-ytdlp-pot-provider`, but it's not present in the [yt-dlp](https://github.com/NixOS/nixpkgs/blob/nixos-25.11/pkgs/by-name/yt/yt-dlp/package.nix)

Maintainers: @SuperSandro2000 @FlameFlag

---
GitHub: https://github.com/NixOS/nixpkgs/issues/477344
