From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kanidmWithSecretProvisioning_1_9: Missing parameter '--from-environment'
Date: Sun, 03 May 2026 11:44:35 +0000
Message-ID: <515696.c4366089736@nixpkgs.nixlore.dev>
In-Reply-To: <515696@nixpkgs.nixlore.dev>
References: <515696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515696#issuecomment-4366089736
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `from_environment` option is introduced by a separate set of small provisioning patches.  ~~The patches do contain this option... (https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/servers/kanidm/provision-patches/1_9/recover-account.patch).~~ Something must be weird, looks like a breakage introduced by the patch version. Investigation further..
