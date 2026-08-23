From: "rajil" <rajil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bulwark: init at 1.9.0, nixos/bulwark: init, nixos/tests/bulwark: add bulwark test
Date: Sun, 23 Aug 2026 03:55:09 +0000
Message-ID: <504200.c5384092331@nixpkgs.nixlore.dev>
In-Reply-To: <504200@nixpkgs.nixlore.dev>
References: <504200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504200#issuecomment-5384092331
X-GitHub-Login: rajil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just finished plugins. You should be able to set `services.bulwark.plugins = [ pkgs.bulwark-plugins.pgp-true-end-to-end ];` The plugins are loaded and enabled, I hope they really work but I’ll test that tomorrow (or in a few hours because it’s past midnight :))

Thanks i installed this. I can see in settings>security the pgp public is being shown (guess it is showing what stalwart server has). However, the emails are not getting decrypted. They are still shown as attachments. There is no plugins in the settings. I am not sure if there is something else i need to do. 

I do see /nix/store/blah-bulwark-admin-config-dir/plugins/pgp-true-end-to-end.json installed.
