From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bambu-studio: crash when login to bambu lab cloud
Date: Mon, 17 Nov 2025 20:20:01 +0000
Message-ID: <440951.c3543684939@nixpkgs.nixlore.dev>
In-Reply-To: <440951@nixpkgs.nixlore.dev>
References: <440951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440951#issuecomment-3543684939
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also using the appimage one, however i encountered that the appimage demands en_GB locale to be set and i was unable to change it by setting any of the locale envvars in profile.
the following snippet worked for me (after logout/login)
```
  i18n.defaultLocale = lib.mkForce "en_GB.UTF-8";

i18n.supportedLocales = [
  "en_GB.UTF-8/UTF-8"
  "en_US.UTF-8/UTF-8"
];
```
