From: "nemeott" <nemeott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/resolved: resurrect extraConfig as a deprecated option
Date: Mon, 19 Jan 2026 02:26:34 +0000
Message-ID: <481484.c3766121575@nixpkgs.nixlore.dev>
In-Reply-To: <481484@nixpkgs.nixlore.dev>
References: <481484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481484#issuecomment-3766121575
X-GitHub-Login: nemeott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess I can check to see if moving the DNS above the domain does anything. Maybe it isn't order dependent? This config does work though, I assume the repeated `DNS=` are just all concatenated together. Somehow on campus wifi, it still uses the NextDNS config and lets me connect to the .edu sites, which it wouldn't before. I'll try the dns-delagte options too; what are the related NixOS options for those?
