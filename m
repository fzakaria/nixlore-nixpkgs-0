From: "Gigahawk" <Gigahawk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] preflight: init at 1.2.0
Date: Tue, 09 Jun 2026 21:24:20 +0000
Message-ID: <522441.c4664194333@nixpkgs.nixlore.dev>
In-Reply-To: <522441@nixpkgs.nixlore.dev>
References: <522441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522441#issuecomment-4664194333
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a similar issue too `Settings schema 'org.gtk.Settings.FileChooser' is not installed`, from some quick googling I imagine this is an issue with your system rather than an issue with this package.

Possibly related:
- https://discourse.nixos.org/t/setting-schema-filechooser-is-not-installed-on-some-programs/66091/6
- https://discourse.nixos.org/t/gtk-file-dialog-causes-segfaults-glib-gio-error-settings-schema-org-gtk-settings-filechooser-does-not-contain-a-key-named-show-type-column/6853/8
- https://github.com/NixOS/nixpkgs/pull/507455

Regardless, looks like a new version got released yesterday so I will be rebuilding later today to see if anything has changed.

Edit: looks like the new release breaks some patches, will have to come back to this later
