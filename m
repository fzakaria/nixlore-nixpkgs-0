From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pycookiecheat: add optional dependencies
Date: Wed, 02 Dec 2026 00:41:58 +0000
Message-ID: <459709.c7330857307@nixpkgs.nixlore.dev>
In-Reply-To: <459709@nixpkgs.nixlore.dev>
References: <459709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459709#issuecomment-7330857307
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry this has taken me a year to get to.

Added to master in the commit above. I went with:

```
gnome-keyring = [
    "pygobject==3.*"
]
kwallet = [
    "dbus-python==1.*"
]
```

Does this seem like it would suit your use case? (No worries if this has long fallen off your radar.)
