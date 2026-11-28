From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pharo: 10.3.4+3.884643b -> 10.3.13
Date: Sat, 28 Nov 2026 11:44:36 +0000
Message-ID: <584815.rc4726829521@nixpkgs.nixlore.dev>
In-Reply-To: <584815.patch.bc715caffe61@nixpkgs.nixlore.dev>
References: <584815@nixpkgs.nixlore.dev> <584815.patch.bc715caffe61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584815#discussion_r4726829521
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/pharo/package.nix b/pkgs/by-name/ph/pharo/package.nix

> The package only builds the vm (the pharo binary), not the pharo image or ide, so the version here is the vm version and not the pharo 14.0.0 that repology/wikidata reports. that mismatch is why nixpkgs-update kept failing: it tried to bump to 14.0.0, the url never existed and the source fetch failed.

would you mind fixing the update script to not run into this issue again in the future? maybe via the [git-updater](https://wiki.nixos.org/wiki/Nixpkgs/Automatic_Updates#Git_Updater)?

```suggestion

passthru.updateScript = ....;

```
