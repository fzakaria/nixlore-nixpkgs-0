From: "rebmit" <rebmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nheko: wrap app binary into bin on darwin
Date: Wed, 11 Feb 2026 13:51:53 +0000
Message-ID: <489379.c3884572515@nixpkgs.nixlore.dev>
In-Reply-To: <489379@nixpkgs.nixlore.dev>
References: <489379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489379#issuecomment-3884572515
X-GitHub-Login: rebmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current output structure looks like this:
```
result
├── Applications
│   └── nheko.app
│       └── Contents
│           ├── Info.plist
│           ├── MacOS
│           │   ├── .nheko-wrapped
│           │   └── nheko
│           └── Resources
│               └── nheko.icns
└── bin
    ├── .nheko-wrapped
    └── nheko
```
This is probably not what we want, marked as draft for now.
