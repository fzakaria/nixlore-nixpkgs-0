From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/firefox-syncserver: add PostgreSQL backend support
Date: Wed, 22 Jul 2026 21:51:46 +0000
Message-ID: <501943.c5051993784@nixpkgs.nixlore.dev>
In-Reply-To: <501943@nixpkgs.nixlore.dev>
References: <501943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501943#issuecomment-5051993784
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both the mysql and the postgresql NixOS tests time out for me.
```
!!! Traceback (most recent call last):
!!!   File "<string>", line 3, in <module>
!!!     machine.wait_until_succeeds("curl -s http://127.0.0.1:5000/__heartbeat__ | jq -e '.database == \"Ok\" and .status == \"OK\"'")
!!! 
!!! RequestedAssertionFailed: action timed out after 900.60 seconds (timeout=900)
```
