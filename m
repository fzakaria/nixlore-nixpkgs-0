From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wpa_supplicant: does not work with multiple explicit interfaces
Date: Tue, 09 Jun 2026 14:57:41 +0000
Message-ID: <529889.c4661061968@nixpkgs.nixlore.dev>
In-Reply-To: <529889@nixpkgs.nixlore.dev>
References: <529889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529889#issuecomment-4661061968
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it was broken by abb06beb97f14e592131f2396f56d84226aad4b5. It seems the fix is to just change the command to `mkdir -p`.
