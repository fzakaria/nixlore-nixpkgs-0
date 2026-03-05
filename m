From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openbao: Allow openbao service sockets to be accessed by other services
Date: Thu, 05 Mar 2026 09:07:28 +0000
Message-ID: <496820.c4003494833@nixpkgs.nixlore.dev>
In-Reply-To: <496820@nixpkgs.nixlore.dev>
References: <496820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496820#issuecomment-4003494833
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for me there are couple ways to approach this

you can disable dynamic user completely so that protect system isn’t strict by default and users and configuration openbao to read environment files for sops or other secret management tool (imo it would be better to do this downstream at your call site)

or add both user and group knob for openbao, and fall back to dynamic user

cc original author @Kranzes
