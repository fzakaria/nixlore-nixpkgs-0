From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisper: built with `-no-pie` (prebuilt libraries)
Date: Sat, 01 Nov 2025 01:39:22 +0000
Message-ID: <457358.c3475392932@nixpkgs.nixlore.dev>
In-Reply-To: <457358@nixpkgs.nixlore.dev>
References: <457358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457358#issuecomment-3475392932
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The vendored precompiled libraries are 8 years old so it seems likely they're vulnerable and this package should be marked insecure, eg zlib version would be impacted by CVE-2022-37434.
