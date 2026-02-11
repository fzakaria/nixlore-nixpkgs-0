From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] js8call: replace with js8call-improved
Date: Wed, 11 Feb 2026 08:21:11 +0000
Message-ID: <486609.rc2791972105@nixpkgs.nixlore.dev>
In-Reply-To: <486609.rc2791836413@nixpkgs.nixlore.dev>
References: <486609@nixpkgs.nixlore.dev> <486609.rc2791836413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486609#discussion_r2791972105
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/js8call/package.nix b/pkgs/by-name/js/js8call/package.nix

The vast majority of unix commands are lowercase, it would align with the standard for the system, what users expect and was previous behavior. Asking the project to fix this upstream in js8call-improved would be a good idea long term. 

This is what js8call off `master` builds for previous version of js8call note `results/bin/js8call` (lowercase):

```
$ tree result/
result/
├── bin
│   ├── js8call
│   ├── rigctld-local
│   └── rigctl-local
└── share
    ├── applications
    │   └── js8call.desktop
    ├── doc
    │   └── js8call
    │       ├── COPYING
    │       ├── INSTALL
    │       ├── INSTALL-WSJTX
    │       └── README
    ├── js8call
    │   └── eclipse.txt
    └── pixmaps
        └── js8call_icon.png
 ```
