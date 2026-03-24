From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netavark expects `services.firewalld.settings` to generate booleans as `yes`/`no`
Date: Tue, 24 Mar 2026 03:52:49 +0000
Message-ID: <502922.c4115216720@nixpkgs.nixlore.dev>
In-Reply-To: <502922@nixpkgs.nixlore.dev>
References: <502922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502922#issuecomment-4115216720
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I _think_ using `true` and `false` should always be supported as per https://github.com/firewalld/firewalld/blob/v2.4.0/src/firewall/core/fw.py#L473-L481.
