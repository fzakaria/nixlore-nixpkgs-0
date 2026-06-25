From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Cosmic stable 1.1.0
Date: Thu, 25 Jun 2026 15:05:13 +0000
Message-ID: <534794.r4572222283@nixpkgs.nixlore.dev>
In-Reply-To: <534794@nixpkgs.nixlore.dev>
References: <534794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534794#pullrequestreview-4572222283
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

### Automatic testing:
  - [x] `nixosTests.cosmic*` are successful.

### Manual testing:
  - In the ISO:
    - [x] The ISO autologins into the COMSIC DE session.
    - [x] Session lock with panel and `loginctl lock-session` correctly drops me to the greeter.
    - [x] Session unlock works.
    - [x] Manual testing of first-party programs. Nothing broken.
    - [x] Shutdown with panel button works.
  - [x] Newly added `cosmic-monitor` package displays the correct values in the ISO and on my laptop.

Reviewed-by: thefossguy <thefossguy@users.noreply.github.com>
