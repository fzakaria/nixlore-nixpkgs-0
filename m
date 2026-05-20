From: "danisosa2001" <danisosa2001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modrinth-app: fix file picker
Date: Wed, 20 May 2026 19:55:02 +0000
Message-ID: <476923.c4502114525@nixpkgs.nixlore.dev>
In-Reply-To: <476923@nixpkgs.nixlore.dev>
References: <476923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476923#issuecomment-4502114525
X-GitHub-Login: danisosa2001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this be backported to nixos-25.11? 

When exporting a modpack, GLib crashes with:

    GLib-GIO-ERROR: Settings schema 'org.gtk.Settings.FileChooser' is not installed

  Tested locally with an overlay, export works correctly after the change.
