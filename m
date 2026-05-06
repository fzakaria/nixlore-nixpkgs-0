From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fingerd: init at 0.2.2-unstable-2025-11-20 and add NixOS module
Date: Wed, 06 May 2026 03:12:30 +0000
Message-ID: <515621.c4384797924@nixpkgs.nixlore.dev>
In-Reply-To: <515621@nixpkgs.nixlore.dev>
References: <515621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515621#issuecomment-4384797924
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on `aarch64-darwin` using the following setup:
```
echo "foo" > ~/.plan
sudo socat TCP-LISTEN:79,reuseaddr,fork TCP:127.0.0.1:1337
fingerd -listen=:1337 -alias-file="" -homes-dir=/Users
finger $USER@localhost
```
