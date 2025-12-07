From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv: composeAndroidPackages fails to build when platformVersions set to latest
Date: Sun, 07 Dec 2025 01:10:04 +0000
Message-ID: <468525.c3621448902@nixpkgs.nixlore.dev>
In-Reply-To: <468525@nixpkgs.nixlore.dev>
References: <468525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468525#issuecomment-3621448902
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes - the real fix is basically keying all the API versions by their major versions and picking the latest by the full string, which I have been experimenting with. Android API levels have been these integers for a while which rather confuses things.
