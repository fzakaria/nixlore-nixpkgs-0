From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-pass-cli: init at 1.3.2
Date: Mon, 15 Dec 2025 13:07:22 +0000
Message-ID: <470407.c3655546454@nixpkgs.nixlore.dev>
In-Reply-To: <470407@nixpkgs.nixlore.dev>
References: <470407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470407#issuecomment-3655546454
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, logging in on linux fails with:

```
 > result/bin/pass-cli login
Error: Error creating client features

Caused by:
    0: Failed to get encryption key for database
    1: Could not get local key from keyring
    2: Error accessing keyring: No matching entry found in secure storage
```
