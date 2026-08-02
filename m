From: "theoparis" <theoparis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xlibre-xserver: init at unstable-2026-08-01
Date: Sun, 02 Aug 2026 02:03:57 +0000
Message-ID: <494200.c5154570576@nixpkgs.nixlore.dev>
In-Reply-To: <494200@nixpkgs.nixlore.dev>
References: <494200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494200#issuecomment-5154570576
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to bump it to the latest unstable revision as the latest release (25.2.1) is broken:
```
...
error: 'DRM_FORMAT_MOD_INVALID' undeclared (first use in this function)
...
error: 'glamor_dri3_info' undeclared (first use in this function)
```
