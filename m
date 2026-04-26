From: "sepointon" <sepointon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudflared: allow systemd credentials as relative paths
Date: Sun, 26 Apr 2026 06:32:56 +0000
Message-ID: <511198.c4321433531@nixpkgs.nixlore.dev>
In-Reply-To: <511198@nixpkgs.nixlore.dev>
References: <511198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511198#issuecomment-4321433531
X-GitHub-Login: sepointon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should note there's an alternative design where the config grows a new field specifically for a systemd credential name, which would conflict with `credentialsFile`; `credentialsFile` could then remain an absolute path.
