From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netboxPlugins.netbox-lifecycle: init at 1.1.9, python3Packages.pydriller: init at 2.9, netboxPlugins.netbox-config-backup: init at 2.2.2, netboxPlugins.netbox-lists: init at 4.0.4, netboxPlugins.netbox-security: init at 1.4.5
Date: Sun, 24 May 2026 22:23:07 +0000
Message-ID: <523753.c4530238186@nixpkgs.nixlore.dev>
In-Reply-To: <523753@nixpkgs.nixlore.dev>
References: <523753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523753#issuecomment-4530238186
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest release of netbox-security requires netbox 4.6, which is not in unstable, so for now a old version of the plugin (1.4.5) has been packaged instead of the latest release, to ensure support with unstable.
https://github.com/user-attachments/assets/84491d93-d6d7-463d-bd30-3e85e1df9c13
