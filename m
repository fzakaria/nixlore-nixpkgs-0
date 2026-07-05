From: "Kolkman" <Kolkman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/telegraf: fails to launch when environmentFiles is set
Date: Sun, 05 Jul 2026 10:34:52 +0000
Message-ID: <512435.c4885697677@nixpkgs.nixlore.dev>
In-Reply-To: <512435@nixpkgs.nixlore.dev>
References: <512435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512435#issuecomment-4885697677
X-GitHub-Login: Kolkman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I withdraw this issue.
As a NOOB I had not realized that /var/run/telegraf is being deleted when the service failes

After setting `systemd.services.telegraf.serviceConfig.RuntimeDirectoryPreserve = "yes"; ` I was able to confirm that the file was being created. I just made an error that made it fail to load.
