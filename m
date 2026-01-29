From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mpd: allow to explicitly close firewall without a warning
Date: Thu, 29 Jan 2026 11:43:59 +0000
Message-ID: <484995.c3817140765@nixpkgs.nixlore.dev>
In-Reply-To: <484995@nixpkgs.nixlore.dev>
References: <484995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484995#issuecomment-3817140765
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes:
```
settings.bind_to_address = "[::]";
openFirewall = false;
```
