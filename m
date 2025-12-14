From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.elementary-screenshot: Do not use portals
Date: Sun, 14 Dec 2025 11:00:14 +0000
Message-ID: <470686.c3650712753@nixpkgs.nixlore.dev>
In-Reply-To: <470686@nixpkgs.nixlore.dev>
References: <470686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470686#issuecomment-3650712753
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amz-x I just noticed that io.elementary.screenshot no longer opens after 10cea96468c86e915d18b07306fb3308f1a810a9. Given that upstream does not have a response to the x-d-p-pantheon issue yet, do you have a preference that whether I should just downgrade elementary-screenshot as well, or revert 10cea96468c86e915d18b07306fb3308f1a810a9 ?
