From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obscura: init at 0.1.10
Date: Fri, 24 Jul 2026 16:51:10 +0000
Message-ID: <514273.rc3646873952@nixpkgs.nixlore.dev>
In-Reply-To: <514273.patch.7af511f42fb7@nixpkgs.nixlore.dev>
References: <514273@nixpkgs.nixlore.dev> <514273.patch.7af511f42fb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514273#discussion_r3646873952
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obscura/update.sh b/pkgs/by-name/ob/obscura/update.sh

I'm getting an error here:
```
Running update for:
Enqueuing group of 1 packages
 - obscura-0.1.1: UPDATING ...
 - obscura-0.1.1: ERROR

--- SHOWING ERROR LOG FOR obscura-0.1.1 ----------------------

jq: parse error: Invalid numeric literal at line 1, column 2


--- SHOWING ERROR LOG FOR obscura-0.1.1 ----------------------
The update script for obscura-0.1.1 failed with exit code 5
```
It is a toml file, not json. Maybe try tomlq?
