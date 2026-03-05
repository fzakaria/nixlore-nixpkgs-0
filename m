From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cm-unicode: fix install phase
Date: Thu, 05 Mar 2026 11:28:32 +0000
Message-ID: <496829.r3895830167@nixpkgs.nixlore.dev>
In-Reply-To: <496829@nixpkgs.nixlore.dev>
References: <496829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496829#pullrequestreview-3895830167
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Oh wow, thanks for noticing my terrible vim keybinding skills, i dont even know how i did that 👀
The `$` is a remain of the `${pname}`, but since it was building (because it skipped the phase entirely), i haven't noticed it :<
```
result
└── share
    ├── doc
    │   └── cm-unicode-0.7.0
    │       ├── FontLog.txt
    │       └── README
    └── fonts
        └── opentype
            ├── cmunbbx.otf
            ├── cmunbi.otf
            ├── cmunbl.otf
            ...
```

Reviewed-by: Sigmanificient <Sigmanificient@users.noreply.github.com>
