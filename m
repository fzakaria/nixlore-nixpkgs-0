From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] home-assistant: 2026.4.0 -> 2026.4.1
Date: Sun, 05 Apr 2026 09:02:04 +0000
Message-ID: <506428.c4188567453@nixpkgs.nixlore.dev>
In-Reply-To: <506428@nixpkgs.nixlore.dev>
References: <506428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506428#issuecomment-4188567453
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`home-assistant-custom-components.polaris-mqtt` hash mismatch:

```
┃             specified: sha256-GKwc9EwPygA1ZJx7wcDOdV7FzhOdrNhQuKv3h35NgUU=
┃                   got: sha256-H/SYO3suxtLnvAvk2gdgMT+gBlvymmgmvRCVk1zMtHo=
┃         expected path: /nix/store/b7468mkmgnjn8ln9vpahlyil5gq7b9pj-source
┃              got path: /nix/store/v2ijpgm7zh2ddh7l7qxlzf9l0ijvfgk5-source
```

I can PR an update, but it would be nice to have a diff of the sources.
