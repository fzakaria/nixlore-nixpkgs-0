From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jitsi-meet: 1.0.8043 -> 1.0.8792, from GitHub
Date: Sun, 09 Nov 2025 10:02:55 +0000
Message-ID: <426541.c3507879897@nixpkgs.nixlore.dev>
In-Reply-To: <426541@nixpkgs.nixlore.dev>
References: <426541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426541#issuecomment-3507879897
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah... because we can't use `jitsi-meet.src` anymore as a trick to work around `knownVulnerabilities`, because the `src` doesn't have the required file...

If you want, we could ignore the vulns by removing `inherit (olm.meta) knownVulnerabilities;` in `pkgs/by-name/ji/jitsi-meet/package.nix`, but to me that is just as incorrect...
