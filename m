From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sonarr: conditionally provision required directories with StateDirectory
Date: Sun, 25 Jan 2026 16:42:08 +0000
Message-ID: <479148.c3796925489@nixpkgs.nixlore.dev>
In-Reply-To: <479148@nixpkgs.nixlore.dev>
References: <479148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479148#issuecomment-3796925489
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @aanderse, I've added the logic with `StateDirectory`. Sonarr seems to create the required subdir structure. For my existing deployment I ran.


```console
find /var/lib/sonarr/.config/NzbDrone -type d -exec chmod 755 {} \;
find /var/lib/sonarr/.config/NzbDrone -type f -exec chmod 644 {} \;
```
