From: "hukasu" <hukasu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Have `services.ratbagd` create a folder on `.local` for custom devices and add path to `XDG_DATA_DIRS`
Date: Fri, 26 Dec 2025 14:03:59 +0000
Message-ID: <474338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474338
X-GitHub-Login: hukasu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A discussion on discord from over a year ago suggested that creating a directory, adding a `.device` on it, and adding that directory to `XDG_DATA_DIRS` could be a solution.

Looking around the repository and there seems to be a way to add a path to an env var on the derive of a package, could someone do that to decrease the friction for the average user?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/474338
