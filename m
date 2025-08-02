From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liquibase: disable analytics/telemetry which is on by default since `v4.30` (since NixOS 25.05)
Date: Sat, 02 Aug 2025 19:10:36 +0000
Message-ID: <426771.r3081202722@nixpkgs.nixlore.dev>
In-Reply-To: <426771@nixpkgs.nixlore.dev>
References: <426771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426771#pullrequestreview-3081202722
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This may introduce issues running liquibase in (Nix) sandboxes etc otherwise

I approved because I support disabling telemetry, but if this change breaks features, this should not be merged. 

We have a lot of packages that have telemetry and they are there for a good reason. 

Even if the devs/company behind it just wants to spy on its users (google-chrome, edge), it should be left to the user I believe.

Ultimately it should be left to the user I believe.
