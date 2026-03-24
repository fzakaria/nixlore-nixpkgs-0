From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: fix check of config file
Date: Tue, 24 Mar 2026 19:49:10 +0000
Message-ID: <501959.c4120936090@nixpkgs.nixlore.dev>
In-Reply-To: <501959@nixpkgs.nixlore.dev>
References: <501959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501959#issuecomment-4120936090
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe a changelog entry should be written in the release notes for this. It seems like a common use case to define paths to zone files.

I ran nixpkgs-review but unfortunately it didn't really rebuild much. I wonder if more in-tree tests broke, too. The in-tree bind test is very, very basic.
