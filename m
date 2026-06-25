From: "sjcobb2022" <sjcobb2022@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/apparmor: causes `audit-rules-nixos.service` to fail
Date: Thu, 25 Jun 2026 14:30:29 +0000
Message-ID: <483085.c4800436060@nixpkgs.nixlore.dev>
In-Reply-To: <483085@nixpkgs.nixlore.dev>
References: <483085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483085#issuecomment-4800436060
X-GitHub-Login: sjcobb2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closed by #533428

The previous solutions do not address the root cause of the issue and actually mask it somewhat.

Moving the LSM modules fixes this problem.
