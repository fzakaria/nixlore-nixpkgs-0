From: "fooness" <fooness@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `radarr`, `sonarr`, and `prowlarr` are referencing deprecated name *NzbDrone*
Date: Fri, 07 Nov 2025 10:17:03 +0000
Message-ID: <459421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459421
X-GitHub-Login: fooness
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The packages `radarr`, `sonarr`, and `prowlarr` are referencing a deprecated package/name *“NzbDrone”*, which might have been a precursor to these (or one of those) packages, if I understand correctly.

- https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20nzbdrone&type=code

The *default* `dataDir` for *sonarr* is configured as `default = "/var/lib/sonarr/.config/NzbDrone";` …

- https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/misc/servarr/sonarr.nix#L19

Maybe these packages should be updated to reflect the current names, and not reference some *other* name which might or might not have been related to the packages?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/459421
