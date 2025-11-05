From: "gradientvera" <gradientvera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/crowdsec: notifications don't work due to missing binaries
Date: Wed, 05 Nov 2025 07:28:29 +0000
Message-ID: <458213.c3489730931@nixpkgs.nixlore.dev>
In-Reply-To: <458213@nixpkgs.nixlore.dev>
References: <458213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458213#issuecomment-3489730931
X-GitHub-Login: gradientvera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TornaxO7 Here, on the [latest Crowdsec release](https://github.com/crowdsecurity/crowdsec/releases/download/v1.7.3/crowdsec-release.tgz), under `cmd`. From what I read in the [documentation](https://docs.crowdsec.net/docs/local_api/notification_plugins/intro#configuration), usually all of these `notification-*` binaries go under the plugins folder.

Checking the Crowdsec source, it seems the notification binaries are Go subpackages that the nix package here doesn't seem to compile.
