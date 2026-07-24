From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qBittorrent: add configFile option
Date: Fri, 24 Jul 2026 16:05:18 +0000
Message-ID: <545150.c5071855604@nixpkgs.nixlore.dev>
In-Reply-To: <545150@nixpkgs.nixlore.dev>
References: <545150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545150#issuecomment-5071855604
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

True, having a `configFile` option is pretty common in nixpkgs. However, when the `serverConfig` option is there, having a `configFile` option is a bit redundant imo. As explained in this [rfc](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) a `serverConfig` option has benefits over a string/file. 

The current module allows users to specify their config through `serverConfig`. Additionally it doesn't block users, who don't want to use this option, from supplying their own config. Lastly, user can edit the config through the webui and not declare any config. 

I don't see the need to add an option for `configFile` right now. Don't be discouraged to open another PR, having this discussion is already useful, even if this PR doesn't get merged.
