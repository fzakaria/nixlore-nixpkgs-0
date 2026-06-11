From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freshrss: default-user cannot be empty but is set
Date: Thu, 11 Jun 2026 08:51:54 +0000
Message-ID: <530367.c4678833966@nixpkgs.nixlore.dev>
In-Reply-To: <530367@nixpkgs.nixlore.dev>
References: <530367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530367#issuecomment-4678833966
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if this is expected. I completed the install, using same details (database, user) defined in nix. All is working, I'm connected to the existing db instance, all data in place. After a restart the `freshrss-config` service is happy. So it seems that the issue is only about "fresh installs".
