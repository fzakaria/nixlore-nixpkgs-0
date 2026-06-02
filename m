From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incus OVN TLS verification accepts peer-supplied roots and permits endpoint impersonation
Date: Tue, 02 Jun 2026 19:38:57 +0000
Message-ID: <517660.c4606379788@nixpkgs.nixlore.dev>
In-Reply-To: <517660@nixpkgs.nixlore.dev>
References: <517660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517660#issuecomment-4606379788
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `incus-lts` package on nixos-25.11 package has now been marked as vulnerable: #527134

The recommendation is to update to either 7.0 (which is even available via the `incus` package on nixos-25.11) or update to 26.05 and get 7.0 or 7.1 there.
