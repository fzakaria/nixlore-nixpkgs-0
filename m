From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/syncthing: fix ignorePatterns error
Date: Wed, 18 Mar 2026 12:28:24 +0000
Message-ID: <496885.r3967450399@nixpkgs.nixlore.dev>
In-Reply-To: <496885@nixpkgs.nixlore.dev>
References: <496885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496885#pullrequestreview-3967450399
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks better, thanks! I have another would-be-nice request: Let's split the 2nd commit into 2 separate commits. Meaning instead of:

```
nixosTests.syncthing-many-devices: Test also IDs with white spaces
```

Let's commit:

```
nixosTests.syncthing-many-devices: make IDsToDelete a list of attribute sets
nixosTests.syncthing-many-devices: Test a folder ID with white spaces
```
