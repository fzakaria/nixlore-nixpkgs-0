From: "bogdanbiv" <bogdanbiv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netbird: Netbird Service does not start, connect is not actually possible
Date: Sun, 08 Mar 2026 10:34:43 +0000
Message-ID: <497484.c4018806986@nixpkgs.nixlore.dev>
In-Reply-To: <497484@nixpkgs.nixlore.dev>
References: <497484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497484#issuecomment-4018806986
X-GitHub-Login: bogdanbiv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"Are you sure it's a bug?" Me:"Yes"
Also me, after reading _/nix/store/*-netbird.md_: Oh I need to activate the service in my config?
```nix 
{
  services.netbird.enable = true;
}```
