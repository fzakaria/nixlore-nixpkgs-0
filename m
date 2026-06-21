From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mariadb: mark insecure
Date: Sun, 21 Jun 2026 20:23:26 +0000
Message-ID: <533963.c4763187760@nixpkgs.nixlore.dev>
In-Reply-To: <533963@nixpkgs.nixlore.dev>
References: <533963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533963#issuecomment-4763187760
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with switching to the sqlite backend like this is that there is no migration process in place, so users will just observe their data magically disappear. That's very bad. Is there a reason we can't update/patch mariadb?
