From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkit: 126 -> 127
Date: Mon, 22 Dec 2025 01:08:14 +0000
Message-ID: <473068.c3679890491@nixpkgs.nixlore.dev>
In-Reply-To: <473068@nixpkgs.nixlore.dev>
References: <473068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473068#issuecomment-3679890491
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks.

One way to test it without rebuilding everything would be setting `security.polkit.package` NixOS option to an overridden package while keeping rest of the system on the old version.

Looking at the [upstream diff](https://github.com/polkit-org/polkit/compare/126...127), at minimum, we can probably remove `polkit-agent-helper-1` from `nixos/modules/security/polkit.nix`.
