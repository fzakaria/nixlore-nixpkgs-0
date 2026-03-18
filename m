From: "cdombroski" <cdombroski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.fetchNupkg: neutralize avalonia.buildservices
Date: Wed, 18 Mar 2026 01:28:04 +0000
Message-ID: <500497.c4079032138@nixpkgs.nixlore.dev>
In-Reply-To: <500497@nixpkgs.nixlore.dev>
References: <500497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500497#issuecomment-4079032138
X-GitHub-Login: cdombroski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what the ideal solution is, but we definitely should have something better than sprinkling AVALONIA_TELEMETRY_OPTOUT everywhere just so that our builds pass.
