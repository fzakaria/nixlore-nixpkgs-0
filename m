From: "DaVinci42" <DaVinci42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lemurs: `lemurs` + `labwc` cannot login
Date: Wed, 11 Feb 2026 16:50:12 +0000
Message-ID: <489407.c3885671181@nixpkgs.nixlore.dev>
In-Reply-To: <489407@nixpkgs.nixlore.dev>
References: <489407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489407#issuecomment-3885671181
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like a seatd permission issue. Have you tried enabling the service in your configuration?
```
services.seatd.enable = true;
```
