From: "AmethystNightshade" <AmethystNightshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.crowdsec: Cannot enable local api
Date: Thu, 06 Nov 2025 19:12:12 +0000
Message-ID: <459224.c3498999103@nixpkgs.nixlore.dev>
In-Reply-To: <459224@nixpkgs.nixlore.dev>
References: <459224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459224#issuecomment-3498999103
X-GitHub-Login: AmethystNightshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

edit to the code in additional notes as i it tested my changes with the setup script that this code is put into:
`if [ ! $(${lib.getExe pkgs.gnugrep} -q password "${cfg.settings.capi.credentialsFile}") ]; then`

this seems to fix the problem. will see if i can get around to creating a pull request soon. i dont have the skills to override the code and test, however i did edit the code once it was generated and tested it.
