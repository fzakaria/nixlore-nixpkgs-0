From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] LibreSSL: Remove unsupported 4.2, make 4.4 the new default
Date: Fri, 06 Nov 2026 20:55:59 +0000
Message-ID: <583359.c6695311975@nixpkgs.nixlore.dev>
In-Reply-To: <583359@nixpkgs.nixlore.dev>
References: <583359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583359#issuecomment-6695311975
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dropping 4.2 we absolutely should do. you can land this directly on master, if you wish; it'd be good to get drops out of the way as early as possible. but this is fine too. can you also add an alias to `pkgs/top-level/aliases.nix`, as something like `libressl_4_2 = throw "'libressl_4_2' has been removed because it is end-of-life"; # Added YYYY-MM-DD`

for changing the default to 4.4: can you confirm that this is completely backwards compatible with 4.3? i can't 100% tell from reading the release notes. if it is, we should be good, but if it's not, you may have to request an exemption from the release managers if you'd like to land this for 26.11.
