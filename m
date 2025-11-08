From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `radarr`, `sonarr`, and `prowlarr` are referencing deprecated name *NzbDrone*
Date: Sat, 08 Nov 2025 22:08:05 +0000
Message-ID: <459421.c3507011668@nixpkgs.nixlore.dev>
In-Reply-To: <459421@nixpkgs.nixlore.dev>
References: <459421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459421#issuecomment-3507011668
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The packages `radarr`, `sonarr`, and `prowlarr` are referencing a deprecated package/name _“NzbDrone”_, which might have been a precursor to these (or one of those) packages, if I understand correctly.

This is correct — NzbDrone is Sonarr’s old name, and what is still used as the C# package name (which is why it’s referenced in all the *arrs).

---

As for the data directory, sure, but by this point it’s a default that people depend on… feel free to submit a PR keying off `stateVersion`, though!

cc @fadenb @purcell @tie @niklaskorz as Sonarr maintainers
