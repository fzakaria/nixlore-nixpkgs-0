From: "michaelvanstraten" <michaelvanstraten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qBittorrent: add configFile option
Date: Fri, 24 Jul 2026 07:36:12 +0000
Message-ID: <545150.c5067363377@nixpkgs.nixlore.dev>
In-Reply-To: <545150@nixpkgs.nixlore.dev>
References: <545150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545150#issuecomment-5067363377
X-GitHub-Login: michaelvanstraten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't follow why your use case ( or any use case other than simply using an existing config file ) isn't met by the current solution.

Are you referring to the `serverConfig` option? If so, I don't really follow. Does qBittorrent support specifing file paths in the config? E.g.:

```conf
[Preferences]
    WebUI\APIKey=/run/secrets/some-secret
```
