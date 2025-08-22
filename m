From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm_1_7: 1.7.1 -> 1.7.3
Date: Fri, 22 Aug 2025 14:48:11 +0000
Message-ID: <434044.c3214646115@nixpkgs.nixlore.dev>
In-Reply-To: <434044@nixpkgs.nixlore.dev>
References: <434044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434044#issuecomment-3214646115
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not 100% sure what is happening yet, this looks to me like the same bug triggered at a later point in time. The first recovery succeeds, but subsequent ones fail - I'll investigate further before drawing a final conclusion, but since the provisioning patch calls an upstream method to reset the password I think it's likely that there still is an upstream bug. I'll try to reproduce it without provisioning.
