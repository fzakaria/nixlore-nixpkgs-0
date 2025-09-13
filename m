From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] obs-studio-plugins: inherit platforms from obs-studio.meta
Date: Sat, 13 Sep 2025 09:36:33 +0000
Message-ID: <441672.rc2346240709@nixpkgs.nixlore.dev>
In-Reply-To: <441672.rc2343481560@nixpkgs.nixlore.dev>
References: <441672@nixpkgs.nixlore.dev> <441672.rc2343481560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441672#discussion_r2346240709
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nd/ndi-6/package.nix b/pkgs/by-name/nd/ndi-6/package.nix

It still works on x86_64 if the result is supposed to look like this?

```sh
.
├── lib
│   └── obs-plugins
│       └── distroav.so
└── share
    └── obs
        └── obs-plugins
            └── distroav
                └── locale
                    ├── ca-ES.ini
                    ├── de-DE.ini
                    ├── en-US.ini
                    ├── es-ES.ini
                    ├── fr-FR.ini
                    ├── hu-HU.ini
                    ├── ko-KR.ini
                    ├── nl-NL.ini
                    ├── ro-RO.ini
                    ├── ru-RU.ini
                    ├── sv-SE.ini
                    ├── uk-UA.ini
                    └── zh-CN.ini

8 directories, 14 files
```
