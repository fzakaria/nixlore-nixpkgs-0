From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Tue, 24 Mar 2026 20:41:15 +0000
Message-ID: <446307.c4121222929@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4121222929
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking into it, the default behaviour is creating a symlink, but if the mode sets write permissions it gets copied from the store. However, this file will be overwritten whenever a rebuild is performed, so any changes done by the service will be lost.

Well then... this will exclude the option to even use `environment.etc` then... alright. Pure bash script it will be then. I'll give it a try tomorrow :saluting_face:
