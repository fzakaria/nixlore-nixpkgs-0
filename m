From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: 4.35.2 -> 5.4.1
Date: Thu, 10 Sep 2026 23:28:13 +0000
Message-ID: <539076.c5626834350@nixpkgs.nixlore.dev>
In-Reply-To: <539076@nixpkgs.nixlore.dev>
References: <539076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539076#issuecomment-5626834350
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a little problem testing this locally. I have a setup involving three certificates on one host. During the migration, one of the three services failed because the account key was already moved. Would you be able to add some sort of lockfile so that the migration is only handled by one running/starting acme service?
