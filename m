From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/coredump: migrate to RFC 42-style settings
Date: Mon, 04 May 2026 02:16:28 +0000
Message-ID: <497098.c4367815630@nixpkgs.nixlore.dev>
In-Reply-To: <497098@nixpkgs.nixlore.dev>
References: <497098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497098#issuecomment-4367815630
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nikstur Thanks! Done. First commit is just the `with lib;` removal, second is the migration. I also extended the existing `systemd-coredump` test: `machine1` now sets `settings.Coredump.Storage = "journal"` and there's a subtest that greps the rendered `coredump.conf` to make sure the settings actually land in the file.
