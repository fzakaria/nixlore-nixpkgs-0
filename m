From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/mautrix-whatsapp: legacy config fails to migrate
Date: Tue, 23 Dec 2025 13:21:06 +0000
Message-ID: <450210.c3686620581@nixpkgs.nixlore.dev>
In-Reply-To: <450210@nixpkgs.nixlore.dev>
References: <450210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450210#issuecomment-3686620581
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like [#420722](https://github.com/NixOS/nixpkgs/pull/420722) has been backported to 25.05 (and is in 25.11) so I think it's safe to close this.
> 
> > Quick question: Is it intended that the modules generates a json config within the config.yaml?
> 
> [@felbinger](https://github.com/felbinger) I'm not sure what you mean by this; are you on the latest 25.11 release?

I'm on 25.11, but state version is still 25.05, even after deleting the file the generated config is in json format
