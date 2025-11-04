From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: Add option createCommand
Date: Tue, 04 Nov 2025 17:46:47 +0000
Message-ID: <456803.c3487322579@nixpkgs.nixlore.dev>
In-Reply-To: <456803@nixpkgs.nixlore.dev>
References: <456803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456803#issuecomment-3487322579
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think an assertion would be best here. If these option values are not used/supported/implemented for any reason, then users should make sure they are unset to avoid confusion.
