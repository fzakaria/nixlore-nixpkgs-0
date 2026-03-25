From: "rafaelcga" <rafaelcga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Wed, 25 Mar 2026 16:02:11 +0000
Message-ID: <446307.c4127802415@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4127802415
X-GitHub-Login: rafaelcga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying the last changes, and my rebuild is currently stuck activating `crowdsec.service` due to the `crowdsec-setup.service` failing with:

```
Mar 25 16:58:54 beelink crowdsec-setup[5859]: Error: cscli console enroll: invalid hub index: unable to read index file: open /var/lib/crowdsec/data/hub/.index.json: no such file or directory. Run 'sudo cscli hub update' to download the index again
```
