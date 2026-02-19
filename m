From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modemmanager: 1.24.0 -> 1.25.95-dev
Date: Thu, 19 Feb 2026 05:53:50 +0000
Message-ID: <476425.c3924840142@nixpkgs.nixlore.dev>
In-Reply-To: <476425@nixpkgs.nixlore.dev>
References: <476425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476425#issuecomment-3924840142
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that the firmware in the Fibocom 850-GL only supports IPv4, not IPv6. At least that is what copilot says about this message:

Feb 19 16:52:51 firebrat NetworkManager[1515]: <warn>  [1771480371.9974] device (wwan0mbim0): retrieving IP configuration failed: modem IP method unsupported
