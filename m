From: "Erwyn" <Erwyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: changedetection-io: Exception: No module named 'playwright'
Date: Tue, 09 Dec 2025 23:26:00 +0000
Message-ID: <466066.c3634711181@nixpkgs.nixlore.dev>
In-Reply-To: <466066@nixpkgs.nixlore.dev>
References: <466066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466066#issuecomment-3634711181
X-GitHub-Login: Erwyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I’m seeing, it seems that the packaging of Changedetection does have the selenium python pachage but not the playwright one. Could be coming from this: https://github.com/NixOS/nixpkgs/blob/nixos-25.11/pkgs/by-name/ch/changedetection-io/package.nix#L72
