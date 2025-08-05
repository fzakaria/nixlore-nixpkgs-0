From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: start vconsole-setup service after local-fs.target
Date: Tue, 05 Aug 2025 17:17:50 +0000
Message-ID: <430883.c3155971639@nixpkgs.nixlore.dev>
In-Reply-To: <430883@nixpkgs.nixlore.dev>
References: <430883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430883#issuecomment-3155971639
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am also using bcachefs if that's a factor. 

Do the paths actually exist on disk? bcachefs is experimental. Maybe you have data loss?
