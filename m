From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modemmanager: 1.24.0 -> 1.25.95-dev
Date: Wed, 11 Feb 2026 20:54:24 +0000
Message-ID: <476425.c3887154906@nixpkgs.nixlore.dev>
In-Reply-To: <476425@nixpkgs.nixlore.dev>
References: <476425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476425#issuecomment-3887154906
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this particular case, if you use an overlay, it will require a lot of stuff to be rebuilt, because a lot of stuff depends on the modemmanager. But I think only the modemmanager binary used by the systemd service needs to be updated for additional modems and/or modem specific bug fixes.
