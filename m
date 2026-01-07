From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wire-desktop: 3.40.3718 -> 3.40.3882
Date: Wed, 07 Jan 2026 16:17:45 +0000
Message-ID: <470456.r3635660654@nixpkgs.nixlore.dev>
In-Reply-To: <470456@nixpkgs.nixlore.dev>
References: <470456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470456#pullrequestreview-3635660654
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

When I run the update script locally this is the commit message:

```
wire-desktop: linux 3.40.3718 -> 3.40.3882, macos 3.40.5285 -> 3.40.5442
```

Why does r-ryantm not generate this same message?
The problem is the version numbers for Linux and Darwin never correspond so it's impossible to make `package: old-version -> new-version` not confusing.
