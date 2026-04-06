From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ankiAddons.anki-contanki: init at 1.0
Date: Mon, 06 Apr 2026 23:42:00 +0000
Message-ID: <507286.c4195597836@nixpkgs.nixlore.dev>
In-Reply-To: <507286@nixpkgs.nixlore.dev>
References: <507286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507286#issuecomment-4195597836
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Contanki controller configuration is very complicated and is mostly done through the gui, the addon will crash without a writable user_files, if it does, how do we expect the user to configure it. Manually write 100+ lines long json config that has no documentation?

How about patching the add-on so that instead of saving profile changes to disk, it provides the JSON for copying? That's already how add-ons trying to save config is handled.
