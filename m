From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ratbagd: add extraDevices and verbose options, update libratbag and piper
Date: Fri, 19 Jun 2026 04:24:53 +0000
Message-ID: <533006.c4748477400@nixpkgs.nixlore.dev>
In-Reply-To: <533006@nixpkgs.nixlore.dev>
References: <533006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533006#issuecomment-4748477400
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested manually by patching libratbag to remove all included .device files, checking that my mouse was not found, then adding back my device using the new option after which it is recognized again.
