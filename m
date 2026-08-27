From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] netbox: remove EOL versions
Date: Thu, 27 Aug 2026 23:23:55 +0000
Message-ID: <556140.c5446401011@nixpkgs.nixlore.dev>
In-Reply-To: <556140@nixpkgs.nixlore.dev>
References: <556140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556140#issuecomment-5446401011
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would also agree that keeping around old versions is not really required for `master` and unstable.

Longterm we only really have to care that the latest version in stable can update to the latest version in unstable/master (so if we only have 4.4/4.5 in stable, then at least 4.6 must be kept in master).
