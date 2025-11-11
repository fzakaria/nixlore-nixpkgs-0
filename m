From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: Add services.nextcloud.settings.mail_* options
Date: Tue, 11 Nov 2025 09:45:52 +0000
Message-ID: <460529.c3515917717@nixpkgs.nixlore.dev>
In-Reply-To: <460529@nixpkgs.nixlore.dev>
References: <460529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460529#issuecomment-3515917717
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@6543 

> and it is one less config option to set

I get your point, but I feel like it's easier to understand by just following the docs. This is also easier for admins who port their config/knowledge from a different method of deployment.

> I'm not sure if we should call it smtp* as e.g. smtpmode=sendmail is clearly not an smtp thing

Well it's how the options are called, but the reason is mostly that even if you use sendmail, the smtp options can apply if you use smtp with sendmail. Like I said, really confusing -_-

> I have tried to create a test for sendmail based on your test

While I feel like it's not the job of the test to check that sendmail actually works, it certainly won't hurt either having this as a test and example for anyone who wants to use it.
