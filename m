From: "ARitz-Cracker" <ARitz-Cracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: UI renders no text
Date: Mon, 27 Jul 2026 22:39:25 +0000
Message-ID: <546204.c5097574209@nixpkgs.nixlore.dev>
In-Reply-To: <546204@nixpkgs.nixlore.dev>
References: <546204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546204#issuecomment-5097574209
X-GitHub-Login: ARitz-Cracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can confirm this workaround works
```
	environment.sessionVariables.XDG_DATA_DIRS = [
		"${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}"
		"${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}"
	];
```
