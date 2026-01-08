From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/roundcube: fix missing pspell dictionaries during setup
Date: Thu, 08 Jan 2026 21:07:39 +0000
Message-ID: <478198.c3725807230@nixpkgs.nixlore.dev>
In-Reply-To: <478198@nixpkgs.nixlore.dev>
References: <478198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478198#issuecomment-3725807230
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before changes:

```
Jan 08 04:22:08 zeus roundcube-setup-start[230250]:  2022081200
Jan 08 04:22:09 zeus roundcube-setup-start[230255]: What version are you upgrading from? Type '?' if you don't know.
Jan 08 04:22:09 zeus roundcube-setup-start[230255]: WARNING: Dependency check failed!
Jan 08 04:22:09 zeus roundcube-setup-start[230255]: (Some of your configuration settings require other options to be configured or additional PHP modules to be installed)
Jan 08 04:22:09 zeus roundcube-setup-start[230255]: - spellcheck_languages: You are missing pspell support for language en (English)
Jan 08 04:22:09 zeus roundcube-setup-start[230255]: - spellcheck_languages: You are missing pspell support for language pt_PT (Portuguese)
Jan 08 04:22:09 zeus roundcube-setup-start[230255]: - spellcheck_languages: You are missing pspell support for language sv (Swedish)
Jan 08 04:22:09 zeus roundcube-setup-start[230255]: Please fix your config files and run this script again!
Jan 08 04:22:09 zeus roundcube-setup-start[230255]: See ya.
Jan 08 04:22:09 zeus roundcube-setup-start[230255]: Executing database schema update.
Jan 08 04:22:09 zeus roundcube-setup-start[230255]: This instance of Roundcube is up-to-date.
Jan 08 04:22:09 zeus roundcube-setup-start[230255]: Have fun!
Jan 08 04:22:09 zeus systemd[1]: roundcube-setup.service: Deactivated successfully.
```

After changes:

```
Jan 08 20:34:32 zeus roundcube-setup-start[247539]:  2022081200
Jan 08 20:34:32 zeus roundcube-setup-start[247540]: What version are you upgrading from? Type '?' if you don't know.
Jan 08 20:34:32 zeus roundcube-setup-start[247540]: Executing database schema update.
Jan 08 20:34:32 zeus roundcube-setup-start[247540]: This instance of Roundcube is up-to-date.
Jan 08 20:34:32 zeus roundcube-setup-start[247540]: Have fun!
Jan 08 20:34:32 zeus systemd[1]: roundcube-setup.service: Deactivated successfully.
```
