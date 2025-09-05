From: "arichtman" <arichtman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/Kanidm: services.kanidm.provision.autoRemove defaults destroy the built-in user's permissions
Date: Fri, 05 Sep 2025 22:47:19 +0000
Message-ID: <434121.c3259953359@nixpkgs.nixlore.dev>
In-Reply-To: <434121@nixpkgs.nixlore.dev>
References: <434121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434121#issuecomment-3259953359
X-GitHub-Login: arichtman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `idm_admin` user wound up removed from some out-the-box permissions and I had to remigrate the database.

I don't want to spend the time making a new VM and debugging where it happened so I'll close this.
If it turns out to be an issue someone who hits it can comment.
