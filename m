From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.generators.toINI: allow duplicate sections
Date: Tue, 23 Dec 2025 23:38:35 +0000
Message-ID: <473681.c3688214875@nixpkgs.nixlore.dev>
In-Reply-To: <473681@nixpkgs.nixlore.dev>
References: <473681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473681#issuecomment-3688214875
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My reason is more along the lines of it not being a widely-supported "change" to the format, and given that it _does_ modify the type of accepted atoms, I think it probably should be an opt-in option for configuration files that _do_ need/support duplicate sections.
