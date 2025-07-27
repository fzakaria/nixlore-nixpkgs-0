From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cjdns: 21.4 -> 22.1
Date: Sun, 27 Jul 2025 11:39:15 +0000
Message-ID: <426168.c3124331095@nixpkgs.nixlore.dev>
In-Reply-To: <426168@nixpkgs.nixlore.dev>
References: <426168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426168#issuecomment-3124331095
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the CI tests are failing - can we fix them?

Should pass now. I've updated the module so it doesn't rely on `publictoip6` and `makekeys` anymore but instead uses the cjdns-tool utils. Let me know what you think.

Edit: seems to be flaky.
Edit 2: fixed the flakiness by using `wait_until_succeeds` for pings - https://logs.ofborg.org/?attempt_id=e8747bb3-9c18-46e6-abc5-ce65d549dac3&key=nixos%2Fnixpkgs.426168
