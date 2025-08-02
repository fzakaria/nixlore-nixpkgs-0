From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liquibase: disable analytics/telemetry which is on by default since `v4.30` (since NixOS 25.05)
Date: Sat, 02 Aug 2025 19:28:09 +0000
Message-ID: <426771.c3146684101@nixpkgs.nixlore.dev>
In-Reply-To: <426771@nixpkgs.nixlore.dev>
References: <426771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426771#issuecomment-3146684101
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnRTitor I can't follow what you are trying to say? I've added this PR since I think in this instance the way the telemetry was added is a bit unjustified, in particular they broke running liquibase with the default enabled telemetry active (see the linked issue talking about it at least, maybe they've fixed that so far).

Disabling telemetry has no consequence for users.

Leaving it to the users as opt-out and not in is a bit complicated, as they don't provide a global configuration file that would allow not accidentally starting liquibase without the environment variable set.
