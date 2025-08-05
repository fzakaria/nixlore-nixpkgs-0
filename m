From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: start vconsole-setup service after local-fs.target
Date: Tue, 05 Aug 2025 17:21:53 +0000
Message-ID: <430883.c3155983163@nixpkgs.nixlore.dev>
In-Reply-To: <430883@nixpkgs.nixlore.dev>
References: <430883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430883#issuecomment-3155983163
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do the paths actually exist on disk?

Yes. The command if tried in a normal terminal passes. 

> bcachefs is experimental.

I don't think this is a Bcachefs issue persay. Because people who don't use Bcachefs also encounter it.

Bcachefs itself is almost stable, and is set to remove experimental flag in 6.18.
