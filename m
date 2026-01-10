From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/slimevr-server: init
Date: Sat, 10 Jan 2026 21:29:12 +0000
Message-ID: <466042.c3733573561@nixpkgs.nixlore.dev>
In-Reply-To: <466042@nixpkgs.nixlore.dev>
References: <466042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466042#issuecomment-3733573561
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ImSapphire Probably not, since it won't find its own port to run on and would just conflict with another instance if two users logged in. I believe as it is running as a single user, it could facilitate multi-user usage if you only run one main instance, whereas running it as a user service would just break it when multiple users log in.
