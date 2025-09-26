From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/crowdsec: Use sensible defaults so that the module does not fail when simply enabling it
Date: Fri, 26 Sep 2025 11:09:56 +0000
Message-ID: <445342.c3338172647@nixpkgs.nixlore.dev>
In-Reply-To: <445342@nixpkgs.nixlore.dev>
References: <445342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445342#issuecomment-3338172647
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (...) and we need a location where the crowdsec service will be able to write the file.

I just tried to execute `crowdsec` in my terminal but it was complaining that it didn't exist. So it looks like as if the default config file doesn't even get created by `crowdsec` itself (or I'm remembering it wrong). I can try that out again later. But first, it's lunchtime :D
