From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/Kanidm: services.kanidm.provision.autoRemove defaults destroy the built-in user's permissions
Date: Sat, 16 Aug 2025 10:52:17 +0000
Message-ID: <434121.c3193580864@nixpkgs.nixlore.dev>
In-Reply-To: <434121@nixpkgs.nixlore.dev>
References: <434121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434121#issuecomment-3193580864
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> means the built-in users get their permissions wiped

I'm not following, what exactly got wiped? The `autoRemove` option will remove any users that get removed from provisioning config when they have been provisioned earlier. It doesn't touch built in users.
