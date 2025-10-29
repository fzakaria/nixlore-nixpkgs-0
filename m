From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant: TypeError: ClientXMPP.connect() got an unexpected keyword argument 'force_starttls'
Date: Wed, 29 Oct 2025 21:58:39 +0000
Message-ID: <456809.c3464297632@nixpkgs.nixlore.dev>
In-Reply-To: <456809@nixpkgs.nixlore.dev>
References: <456809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456809#issuecomment-3464297632
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Home Assistant added support for slixmpp 1.10.0 only in 2025.7.0. 

We need to downgrade slixmpp for home-assistant on nixos-25.05 then.
